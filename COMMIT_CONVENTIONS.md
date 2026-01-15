# 📝 Git Commit Conventions

This project follows [Conventional Commits](https://www.conventionalcommits.org/) specification for clear and consistent commit messages.

## 🎯 Commit Message Format

```
<type>(<scope>): <subject>

[optional body]

[optional footer]
```

### Structure Breakdown

- **type**: The category of change (see types below)
- **scope**: The area of the codebase affected (optional)
- **subject**: A brief description of the change (imperative mood)
- **body**: Detailed explanation of the change (optional)
- **footer**: Breaking changes or issue references (optional)

## 🏷️ Commit Types

### Primary Types

| Type | Description | Example |
|------|-------------|---------|
| **feat** | New feature | `feat(auth): add OAuth login` |
| **fix** | Bug fix | `fix(api): resolve CORS error` |
| **docs** | Documentation only | `docs(readme): update setup instructions` |
| **style** | Code style/formatting | `style: fix indentation in App.js` |
| **refactor** | Code refactoring | `refactor(utils): simplify date helper` |
| **perf** | Performance improvement | `perf(api): optimize database queries` |
| **test** | Add or update tests | `test(auth): add login unit tests` |
| **build** | Build system changes | `build: update webpack config` |
| **ci** | CI/CD changes | `ci: add GitHub Actions workflow` |
| **chore** | Maintenance tasks | `chore: update dependencies` |
| **revert** | Revert previous commit | `revert: revert feat(auth) commit` |

## 🎨 Examples

### Simple Commits

```bash
# Adding a new feature
git commit -m "feat(user): add user profile page"

# Fixing a bug
git commit -m "fix(payment): resolve checkout validation error"

# Updating documentation
git commit -m "docs(api): add endpoint documentation"

# Refactoring code
git commit -m "refactor(auth): extract validation logic"

# Styling changes
git commit -m "style(button): fix spacing and alignment"

# Performance improvement
git commit -m "perf(image): lazy load images on scroll"
```

### Commits with Body

```bash
git commit -m "feat(search): implement advanced search filters

- Add date range filter
- Add category filter
- Add sorting options
- Update UI components"
```

### Commits with Breaking Changes

```bash
git commit -m "feat(api): update authentication endpoints

BREAKING CHANGE: Authentication endpoints now require API version in header.
Clients must include 'API-Version: 2.0' header in all requests."
```

### Commits with Issue References

```bash
git commit -m "fix(login): resolve session timeout issue

Fixes #123
Closes #456"
```

## 📋 Scope Guidelines

Scopes should be specific to your project structure. Common examples:

### Frontend Scopes
- `ui` - UI components
- `auth` - Authentication
- `routing` - Routing logic
- `store` - State management
- `hooks` - Custom hooks
- `api` - API integration
- `styles` - Styling

### Backend Scopes
- `api` - API endpoints
- `db` - Database
- `models` - Data models
- `middleware` - Middleware
- `auth` - Authentication
- `validation` - Input validation
- `utils` - Utilities

### General Scopes
- `config` - Configuration
- `deps` - Dependencies
- `security` - Security
- `tests` - Testing
- `docs` - Documentation

## ✅ Subject Guidelines

### DO ✓

- Use imperative mood ("add" not "added" or "adds")
- Keep it concise (50 characters or less)
- Start with lowercase
- No period at the end
- Be specific and descriptive

```bash
✓ "add user authentication"
✓ "fix memory leak in image processor"
✓ "update API documentation"
```

### DON'T ✗

```bash
✗ "Added user authentication"  # Past tense
✗ "adds authentication"        # Present tense
✗ "Add User Authentication"    # Capitalized
✗ "fix bug."                   # Period at end
✗ "fix stuff"                  # Too vague
✗ "this commit will add a new feature for user authentication with OAuth and social login" # Too long
```

## 📝 Body Guidelines

The body should include:
- **What** changed
- **Why** the change was necessary
- **How** it was implemented (if complex)
- **Impact** of the change

### Example

```
feat(payment): integrate Stripe payment gateway

- Add Stripe SDK integration
- Create payment service layer
- Implement webhook handlers
- Add payment success/failure pages

This allows users to make secure payments directly
through the platform without redirecting to external sites.
```

## 🔖 Footer Guidelines

### Breaking Changes

```
BREAKING CHANGE: remove support for Node.js 12

Node.js 12 has reached end-of-life. Minimum version is now 16.
```

### Issue References

```
Fixes #123
Closes #456, #789
Related to #321
```

## 🚀 Quick Reference

```bash
# Feature
git commit -m "feat(scope): add new feature"

# Bug Fix
git commit -m "fix(scope): fix bug description"

# Documentation
git commit -m "docs(scope): update documentation"

# Style
git commit -m "style(scope): format code"

# Refactor
git commit -m "refactor(scope): refactor component"

# Performance
git commit -m "perf(scope): improve performance"

# Test
git commit -m "test(scope): add tests"

# Build
git commit -m "build(scope): update build config"

# CI/CD
git commit -m "ci(scope): update CI workflow"

# Chore
git commit -m "chore(scope): update dependencies"
```

## 🔄 Branch Naming Convention

Match your branch names with commit types:

```bash
# Feature branches
feature/user-authentication
feature/payment-integration

# Bug fix branches
bugfix/login-error
bugfix/memory-leak

# Hotfix branches (urgent production fixes)
hotfix/security-vulnerability
hotfix/critical-bug

# Refactor branches
refactor/api-structure
refactor/database-queries

# Documentation branches
docs/api-documentation
docs/setup-guide

# Test branches
test/integration-tests
test/unit-tests
```

## 🛠️ Tools & Automation

### Commitlint

Install commitlint to enforce commit conventions:

```bash
npm install --save-dev @commitlint/cli @commitlint/config-conventional
```

**commitlint.config.js**:
```javascript
module.exports = {
  extends: ['@commitlint/config-conventional']
};
```

### Husky

Use Husky to run commitlint on commit:

```bash
npm install --save-dev husky
npx husky init
echo "npx --no -- commitlint --edit \$1" > .husky/commit-msg
```

### Commitizen

Interactive commit message creator:

```bash
npm install --save-dev commitizen cz-conventional-changelog
npx commitizen init cz-conventional-changelog --save-dev --save-exact
```

Then use `git cz` instead of `git commit`.

## 📊 Semantic Versioning

Commits determine version bumps:

- `feat:` → Minor version bump (1.1.0 → 1.2.0)
- `fix:` → Patch version bump (1.1.0 → 1.1.1)
- `BREAKING CHANGE:` → Major version bump (1.1.0 → 2.0.0)

## 🎯 Best Practices

1. **Commit Often**: Small, focused commits are better than large ones
2. **One Change**: Each commit should represent one logical change
3. **Test Before Commit**: Ensure code works before committing
4. **Write Clear Messages**: Future you will thank present you
5. **Use Present Tense**: "add" not "added"
6. **Be Specific**: Avoid vague messages like "fix bug" or "update code"
7. **Reference Issues**: Link commits to issue tracker

## ❌ Common Mistakes

```bash
# Too vague
✗ git commit -m "fix bug"
✓ git commit -m "fix(auth): resolve token expiration bug"

# Too long subject
✗ git commit -m "add a new feature that allows users to upload profile pictures"
✓ git commit -m "feat(profile): add profile picture upload"

# Multiple unrelated changes
✗ git commit -m "add login page and fix navbar and update docs"
✓ Split into three separate commits

# Wrong tense
✗ git commit -m "added new feature"
✓ git commit -m "feat: add new feature"

# Missing type
✗ git commit -m "update readme"
✓ git commit -m "docs(readme): update setup instructions"
```

## 📚 Additional Resources

- [Conventional Commits](https://www.conventionalcommits.org/)
- [Semantic Versioning](https://semver.org/)
- [How to Write a Git Commit Message](https://chris.beams.io/posts/git-commit/)
- [Commitlint](https://commitlint.js.org/)
- [Commitizen](https://github.com/commitizen/cz-cli)

---

**Remember**: Good commit messages are a gift to your future self and your team! 🎁
