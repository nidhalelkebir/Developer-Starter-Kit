# Contributing to Developer Starter Kit

Thank you for your interest in contributing! This guide will help you get started.

## 🎯 Ways to Contribute

- 🐛 Report bugs
- ✨ Suggest new features
- 📝 Improve documentation
- 🔧 Submit pull requests
- 💬 Help others in discussions

## 🚀 Getting Started

### 1. Fork the Repository

Click the "Fork" button at the top right of the repository page.

### 2. Clone Your Fork

```bash
git clone https://github.com/your-username/Dev-starter-kit.git
cd Dev-starter-kit
```

### 3. Create a Branch

```bash
git checkout -b feature/your-feature-name
```

Use the branch naming conventions from [COMMIT_CONVENTIONS.md](COMMIT_CONVENTIONS.md):
- `feature/` for new features
- `bugfix/` for bug fixes
- `docs/` for documentation
- `refactor/` for code refactoring

### 4. Make Your Changes

- Write clean, readable code
- Follow existing code style
- Add comments where necessary
- Update documentation if needed

### 5. Test Your Changes

```bash
# Frontend tests
cd frontend && npm test

# Backend tests
cd backend && npm test
```

### 6. Commit Your Changes

Follow our [commit conventions](COMMIT_CONVENTIONS.md):

```bash
git commit -m "feat(component): add new feature"
```

### 7. Push to Your Fork

```bash
git push origin feature/your-feature-name
```

### 8. Create a Pull Request

1. Go to the original repository
2. Click "New Pull Request"
3. Select your fork and branch
4. Fill in the PR template
5. Submit the PR

## 📋 Pull Request Guidelines

### PR Title

Use conventional commit format:
```
feat(scope): brief description
fix(scope): brief description
docs(scope): brief description
```

### PR Description

Include:
- **What**: What changes did you make?
- **Why**: Why did you make these changes?
- **How**: How did you implement the changes?
- **Testing**: How did you test the changes?
- **Screenshots**: If UI changes, include screenshots

### Example PR Description

```markdown
## What
Added user profile page with edit functionality

## Why
Users need to be able to view and update their profile information

## How
- Created ProfilePage component
- Added profile API endpoints
- Implemented form validation
- Added unit tests

## Testing
- Tested form validation
- Tested API integration
- Added unit tests with 90% coverage

## Screenshots
[Include screenshots if applicable]

Fixes #123
```

## ✅ Code Quality Standards

### JavaScript/TypeScript

- Use ES6+ features
- Follow Airbnb style guide
- Use meaningful variable names
- Keep functions small and focused
- Add JSDoc comments for functions

```javascript
/**
 * Calculate the total price with tax
 * @param {number} price - Base price
 * @param {number} taxRate - Tax rate (0-1)
 * @returns {number} Total price with tax
 */
function calculateTotal(price, taxRate) {
  return price * (1 + taxRate);
}
```

### Code Formatting

Run before committing:
```bash
npm run lint
npm run format
```

### Testing

- Write tests for new features
- Maintain test coverage above 80%
- Test edge cases
- Test error handling

## 🐛 Bug Reports

When reporting bugs, include:

1. **Description**: Clear description of the bug
2. **Steps to Reproduce**: Detailed steps
3. **Expected Behavior**: What should happen
4. **Actual Behavior**: What actually happens
5. **Environment**: OS, browser, Node version, etc.
6. **Screenshots**: If applicable
7. **Additional Context**: Any other relevant information

### Bug Report Template

```markdown
## Bug Description
[Clear and concise description]

## Steps to Reproduce
1. Go to '...'
2. Click on '...'
3. See error

## Expected Behavior
[What should happen]

## Actual Behavior
[What actually happens]

## Environment
- OS: [e.g., Windows 10]
- Browser: [e.g., Chrome 120]
- Node Version: [e.g., 18.17.0]

## Screenshots
[If applicable]

## Additional Context
[Any other information]
```

## 💡 Feature Requests

When suggesting features:

1. **Use Case**: Describe the problem/need
2. **Proposed Solution**: Your suggested implementation
3. **Alternatives**: Other solutions you've considered
4. **Additional Context**: Screenshots, mockups, etc.

## 📝 Documentation

- Update README.md if needed
- Add inline code comments
- Update API documentation
- Include examples

## ⚡ Development Workflow

### Setting Up Development Environment

```bash
# Install dependencies
npm install

# Frontend
cd frontend && npm install

# Backend
cd backend && npm install

# Set up environment variables
cp .env.example .env
# Edit .env with your values
```

### Running Locally

```bash
# Frontend (http://localhost:3000)
cd frontend && npm start

# Backend (http://localhost:5000)
cd backend && npm run dev
```

### Before Submitting PR

```bash
# Run linter
npm run lint

# Format code
npm run format

# Run tests
npm test

# Build to ensure no errors
npm run build
```

## 🔍 Code Review Process

1. **Automated Checks**: CI/CD must pass
2. **Peer Review**: At least one approval required
3. **Testing**: Reviewer may test locally
4. **Feedback**: Address all comments
5. **Merge**: Maintainer merges after approval

## 🚫 What Not to Do

- ❌ Don't commit directly to main/master
- ❌ Don't include unrelated changes in PRs
- ❌ Don't commit secrets or API keys
- ❌ Don't ignore linting errors
- ❌ Don't skip tests
- ❌ Don't make huge PRs (keep them focused)

## 💬 Communication

- Be respectful and constructive
- Ask questions if unclear
- Provide context in discussions
- Be patient with review process

## 📚 Resources

- [GitHub Flow](https://guides.github.com/introduction/flow/)
- [Conventional Commits](https://www.conventionalcommits.org/)
- [How to Write a Good Commit Message](https://chris.beams.io/posts/git-commit/)

## 🙏 Thank You!

Your contributions make this project better for everyone. We appreciate your time and effort! ❤️

---

**Questions?** Open an issue or reach out to the maintainers.
