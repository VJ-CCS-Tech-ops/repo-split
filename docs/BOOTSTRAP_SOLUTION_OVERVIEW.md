# Automated Bootstrap Solution Overview

This document provides a complete overview of the automated bootstrap solution for cloning and customizing the Azure infrastructure exemplar.

## 🎯 Solution Goals

The automated bootstrap solution addresses the challenge of efficiently creating new Azure Landing Zone projects by:

1. **Eliminating Manual Work**: No need to manually edit multiple files
2. **Reducing Errors**: Automated validation and consistent replacements
3. **Standardizing Process**: Same approach for every new project
4. **Supporting Development Environment**: Focus on dev environment setup
5. **Complete Automation**: From repository creation to pipeline setup

## 🏗️ Architecture Overview

```mermaid
graph TB
    A[Exemplar Repository] --> B[Bootstrap Pipeline]
    B --> C[Parameter Collection]
    C --> D[Input Validation]
    D --> E[Repository Cloning]
    E --> F[File Customization]
    F --> G[Target Repository Creation]
    G --> H[Pipeline Setup]
    H --> I[Validation & Summary]
    
    subgraph "User Inputs"
        J[Terraform Reference Code]
        K[Subscription ID]
        L[VNet Resource ID]
        M[Service Connection]
    end
    
    J --> C
    K --> C
    L --> C
    M --> C
```

## 📁 Repository Structure

After bootstrap completion, the new target repository will contain:

```
target-repository/
├── environments/
│   └── dev.tfvars               # ✅ Customized
├── pipelines/
│   └── azure-pipeline.yaml     # ✅ Customized for dev environment
├── main-function.tf             # ✅ All CLP references replaced
├── main-logicapp.tf             # ✅ All CLP references replaced
└── [other terraform files]     # ✅ All customized

# Note: The exemplar's README.md and CUSTOMIZATION_CHECKLIST.md are NOT copied to the target repository.
```

## 🔧 Technical Components

### 1. Bootstrap Pipeline

| File | Description |
|------|-------------|
| `pipelines/bootstrap-pipeline.yaml` | Bash-based bootstrap pipeline for Linux agents |

### 2. Customization Script

| File | Purpose |
|------|---------|
| `scripts/customize-project.sh` | Bash script for file customization |

### 3. Documentation

| File | Purpose |
|------|---------|
| `docs/BOOTSTRAP_GUIDE.md` | Complete usage guide |
| `docs/BOOTSTRAP_SOLUTION_OVERVIEW.md` | This overview document |

## 🔄 Process Flow

### Stage 1: Input Validation
```yaml
✅ Terraform Reference Code format
✅ GUID format for subscription ID
✅ Virtual Network Resource ID format
✅ Required parameters present
✅ Service connection validation skipped (permissions)
```

### Stage 2: Repository Operations
```yaml
✅ Clone exemplar repository
✅ Create/validate target repository
✅ Initialize new Git repository
✅ Set up remote connection
```

### Stage 3: File Customization
```yaml
✅ Replace all CLP/clp references
✅ Update subscription ID
✅ Update virtual network configuration
✅ Update service connection
✅ Update documentation
```

### Stage 4: Pipeline Setup
```yaml
✅ Create deployment pipeline
✅ Configure pipeline parameters
✅ Set up dev environment stage
⚠️ Manual step required: Authorize agent pool & pipeline in target project (instructions provided by bootstrap pipeline output)
```

## 🎛️ Parameter Mapping

| Input Parameter | Used In | Purpose |
|----------------|---------|---------|
| Terraform Reference Code | All files | Replaces CLP/clp throughout |
| Subscription ID | .tfvars, pipeline | Target Azure subscription |
| VNet Resource ID | .tfvars | Network configuration |
| Service Connection | Pipeline | Azure DevOps connection |
| Pool Name | Pipeline | Build agent pool |
| Azure Region | Documentation | Target deployment region |

## 📋 Missing Values Addressed

The bootstrap solution addresses all missing values from the customization checklist:

### From Customization Checklist ✅
- [x] Terraform reference code replacement
- [x] Target Azure subscription ID
- [x] Virtual network resource ID
- [x] Azure region preference
- [x] Service connection name
- [x] Build pool configuration
- [x] Environment-specific configuration
- [x] Pipeline customization
- [x] Documentation updates

### Additional Features ✨
- [x] Single environment focus (development)
- [x] Input validation and error checking
- [x] Automatic cleanup of bootstrap files (README.md, CUSTOMIZATION_CHECKLIST.md from exemplar)
- [x] Complete pipeline setup (requires manual agent pool authorization)
- [x] Repository creation automation
- [x] Service connection validation skipped (permission limitations)

## 🚀 Usage Scenarios

### Scenario 1: Development Environment Project
```yaml
Required: Dev subscription + VNet + Service connection
Result: Ready-to-deploy dev environment
```

### Scenario 2: Cross-Organization Deployment
```yaml
Required: Different Azure DevOps organization/project
Result: Fully isolated project in target organization
```

## 🛡️ Security Considerations

### Permissions Required
- **Azure DevOps**: Project Admin or Build Admin in target project
- **Azure**: Contributor access to target subscription
- **Networking**: Access to virtual network resources

### Secrets Handling
- Uses Azure DevOps service connections (no secrets in code)
- System.AccessToken for Azure DevOps operations
- No sensitive data stored in repository

### Validation
- GUID format validation for subscription ID
- Resource ID format validation for VNet
- Repository existence and emptiness checks
- Service connection validation skipped due to permission limitations

## 🔍 Troubleshooting Matrix

| Error | Cause | Solution |
|-------|-------|----------|
| Repository exists and not empty | Target repo has commits | Use empty repository |
| Service connection not found | Missing in target project | Create service connection first |
| Permission denied | Insufficient rights | Check Azure/DevOps permissions |
| VNet not found | Incorrect resource ID | Verify VNet resource ID format |
| Pipeline creation failed | Missing template repository | Verify repository references |

## 📈 Benefits Summary

### Time Savings
- **Manual Process**: 30-60 minutes of careful editing
- **Automated Process**: 5 minutes of parameter entry + automated execution

### Error Reduction
- **Manual Process**: High risk of missed replacements or typos
- **Automated Process**: Validated replacements and format checking

### Consistency
- **Manual Process**: Varies by person doing customization
- **Automated Process**: Identical process every time

### Maintenance
- **Manual Process**: Update checklist and docs separately
- **Automated Process**: Single script to maintain

## 🎯 Success Criteria

A successful bootstrap execution results in:

1. ✅ New repository created with customized code (excluding specified exemplar docs)
2. ✅ All CLP references replaced with terraform reference code
3. ✅ Dev environment file created and configured
4. ✅ Deployment pipeline created (requires manual agent pool & pipeline authorization)
5. ✅ No manual customization required for code files

## 🔮 Future Enhancements

Potential improvements to consider:

1. **Terraform Validation**: Add `terraform validate` step
2. **Pre-deployment Testing**: Test service connections (when permissions allow)
3. **Resource Validation**: Verify Azure resources exist
4. **Template Versioning**: Support different exemplar versions
5. **Multi-Environment Support**: Add test/prod environments as optional
6. **Rollback Capability**: Ability to undo bootstrap if needed

---

This automated bootstrap solution transforms the manual, error-prone process of project customization into a reliable, repeatable, and fast automated workflow that enables teams to quickly stand up new Azure Landing Zone development projects. 