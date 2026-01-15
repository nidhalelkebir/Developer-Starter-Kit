# 🔒 Security Checklist

A comprehensive security checklist for web applications. Follow these guidelines to ensure your application is secure.

## 📋 Table of Contents

- [Authentication & Authorization](#-authentication--authorization)
- [Data Protection](#-data-protection)
- [API Security](#-api-security)
- [Frontend Security](#-frontend-security)
- [Backend Security](#-backend-security)
- [Database Security](#-database-security)
- [Infrastructure Security](#-infrastructure-security)
- [Dependencies & Supply Chain](#-dependencies--supply-chain)
- [Monitoring & Logging](#-monitoring--logging)
- [Compliance & Privacy](#-compliance--privacy)

---

## 🔐 Authentication & Authorization

### Password Security
- [ ] Implement strong password requirements (min 8 chars, mixed case, numbers, symbols)
- [ ] Hash passwords using bcrypt, Argon2, or PBKDF2 (NEVER store plain text)
- [ ] Set appropriate salt rounds (bcrypt: 10-12 rounds minimum)
- [ ] Implement password reset with secure tokens (expire in 15-30 minutes)
- [ ] Enforce password reset after security incidents

### Session Management
- [ ] Use secure session tokens (cryptographically random, 128+ bits)
- [ ] Set `httpOnly` flag on session cookies
- [ ] Set `secure` flag on cookies (HTTPS only)
- [ ] Set `SameSite=Strict` or `SameSite=Lax` on cookies
- [ ] Implement session timeout (15-30 minutes of inactivity)
- [ ] Implement absolute session timeout (8-12 hours)
- [ ] Regenerate session ID after login
- [ ] Properly invalidate sessions on logout

### JWT Security (if applicable)
- [ ] Use strong secret keys (256+ bits, random)
- [ ] Set short expiration times (15-30 minutes for access tokens)
- [ ] Implement refresh tokens with longer expiration
- [ ] Store refresh tokens securely (httpOnly cookies or secure storage)
- [ ] Validate JWT signature and claims on every request
- [ ] Don't store sensitive data in JWT payload

### Multi-Factor Authentication
- [ ] Implement 2FA/MFA for sensitive operations
- [ ] Support TOTP (Google Authenticator, Authy)
- [ ] Provide backup codes
- [ ] Implement rate limiting on 2FA attempts

### Authorization
- [ ] Implement proper role-based access control (RBAC)
- [ ] Follow principle of least privilege
- [ ] Validate user permissions on every protected route
- [ ] Implement server-side authorization checks (never client-side only)
- [ ] Prevent horizontal privilege escalation (users accessing other users' data)
- [ ] Prevent vertical privilege escalation (users accessing admin functions)

---

## 🛡️ Data Protection

### Encryption
- [ ] Use HTTPS/TLS for all traffic (TLS 1.2 minimum, prefer TLS 1.3)
- [ ] Encrypt sensitive data at rest (AES-256 or equivalent)
- [ ] Encrypt database backups
- [ ] Use HSTS (HTTP Strict Transport Security) header
- [ ] Properly manage and rotate encryption keys

### Sensitive Data Handling
- [ ] Minimize collection of sensitive data (PII, payment info)
- [ ] Never log sensitive data (passwords, tokens, credit cards)
- [ ] Mask sensitive data in UI (credit cards, SSNs)
- [ ] Implement data retention policies
- [ ] Provide secure data deletion (not just soft delete)
- [ ] Comply with GDPR, CCPA, and other privacy regulations

### File Uploads
- [ ] Validate file types (whitelist, not blacklist)
- [ ] Limit file sizes
- [ ] Scan files for malware
- [ ] Store uploads outside web root
- [ ] Use random filenames to prevent path traversal
- [ ] Set proper Content-Type headers
- [ ] Implement Content-Security-Policy for uploaded content

---

## 🌐 API Security

### Input Validation
- [ ] Validate all user inputs server-side
- [ ] Use whitelist validation when possible
- [ ] Sanitize inputs to prevent injection attacks
- [ ] Validate data types, formats, and ranges
- [ ] Reject unexpected fields (no mass assignment)
- [ ] Implement request size limits

### Rate Limiting
- [ ] Implement rate limiting on all API endpoints
- [ ] Use stricter limits on authentication endpoints
- [ ] Use sliding window or token bucket algorithms
- [ ] Return appropriate HTTP 429 status codes
- [ ] Consider IP-based and user-based rate limiting

### CORS Configuration
- [ ] Configure CORS properly (don't use `*` in production)
- [ ] Whitelist specific origins
- [ ] Restrict allowed methods and headers
- [ ] Don't allow credentials with wildcard origins

### API Keys & Tokens
- [ ] Use API keys for external integrations
- [ ] Rotate API keys regularly
- [ ] Implement key revocation mechanism
- [ ] Monitor API key usage
- [ ] Never expose API keys in client-side code

---

## 🖥️ Frontend Security

### Cross-Site Scripting (XSS)
- [ ] Sanitize all user-generated content
- [ ] Use Content-Security-Policy (CSP) headers
- [ ] Avoid using `dangerouslySetInnerHTML` (React) or `v-html` (Vue)
- [ ] Encode output properly
- [ ] Use framework-built-in protections
- [ ] Validate and sanitize URL parameters

### Cross-Site Request Forgery (CSRF)
- [ ] Implement CSRF tokens for state-changing operations
- [ ] Use `SameSite` cookie attribute
- [ ] Verify `Origin` and `Referer` headers
- [ ] Use POST/PUT/DELETE for state changes (not GET)

### Client-Side Security
- [ ] Never store secrets in client-side code
- [ ] Don't trust client-side validation alone
- [ ] Minimize use of `eval()` and similar functions
- [ ] Use Subresource Integrity (SRI) for CDN resources
- [ ] Implement proper error handling (don't expose stack traces)

---

## ⚙️ Backend Security

### SQL Injection Prevention
- [ ] Use parameterized queries or prepared statements
- [ ] Use ORM/query builders properly
- [ ] Validate and sanitize all database inputs
- [ ] Use least privilege database accounts
- [ ] Never concatenate user input into SQL queries

### NoSQL Injection Prevention
- [ ] Sanitize inputs for MongoDB, Redis, etc.
- [ ] Use query builders and avoid raw queries
- [ ] Validate data types
- [ ] Don't use `$where` operator with user input

### Command Injection Prevention
- [ ] Avoid executing shell commands with user input
- [ ] If necessary, use parameterized APIs
- [ ] Whitelist allowed commands
- [ ] Validate and sanitize all inputs

### Server Configuration
- [ ] Disable directory listing
- [ ] Remove default/sample files
- [ ] Hide server version information
- [ ] Implement proper error pages (no stack traces)
- [ ] Use security headers (see below)

### Security Headers
```
✓ Strict-Transport-Security: max-age=31536000; includeSubDomains
✓ X-Content-Type-Options: nosniff
✓ X-Frame-Options: DENY
✓ X-XSS-Protection: 1; mode=block
✓ Content-Security-Policy: default-src 'self'
✓ Referrer-Policy: strict-origin-when-cross-origin
✓ Permissions-Policy: geolocation=(), microphone=()
```

---

## 🗄️ Database Security

### Access Control
- [ ] Use strong database passwords
- [ ] Implement role-based access control
- [ ] Use least privilege principle
- [ ] Separate database users for different operations
- [ ] Don't use root/admin accounts for applications

### Configuration
- [ ] Disable remote root login
- [ ] Change default ports (optional security through obscurity)
- [ ] Enable SSL/TLS for database connections
- [ ] Regularly update database software
- [ ] Enable database auditing

### Backups
- [ ] Implement regular automated backups
- [ ] Encrypt backup files
- [ ] Test backup restoration regularly
- [ ] Store backups in separate, secure location
- [ ] Implement backup retention policy

---

## 🏗️ Infrastructure Security

### Server Hardening
- [ ] Keep all software up to date
- [ ] Disable unnecessary services
- [ ] Configure firewall rules (allow only necessary ports)
- [ ] Implement intrusion detection/prevention
- [ ] Use fail2ban or similar for brute force protection

### Network Security
- [ ] Use VPC/private networks
- [ ] Implement network segmentation
- [ ] Use load balancers with SSL termination
- [ ] Enable DDoS protection
- [ ] Monitor network traffic

### Container Security (Docker/K8s)
- [ ] Use official base images
- [ ] Scan images for vulnerabilities
- [ ] Don't run containers as root
- [ ] Use minimal base images (Alpine, distroless)
- [ ] Implement resource limits
- [ ] Keep containers updated

### Cloud Security
- [ ] Enable MFA for cloud accounts
- [ ] Use IAM roles with least privilege
- [ ] Enable cloud audit logging
- [ ] Encrypt data in transit and at rest
- [ ] Regularly review security groups/firewall rules
- [ ] Use managed services when possible

---

## 📦 Dependencies & Supply Chain

### Dependency Management
- [ ] Regularly update dependencies
- [ ] Audit dependencies for vulnerabilities (`npm audit`, `yarn audit`)
- [ ] Remove unused dependencies
- [ ] Pin dependency versions in production
- [ ] Review dependencies before adding
- [ ] Use dependency scanning tools (Snyk, Dependabot)

### Supply Chain Security
- [ ] Verify package integrity (checksums, signatures)
- [ ] Use private registries for internal packages
- [ ] Implement Software Bill of Materials (SBOM)
- [ ] Monitor for compromised packages
- [ ] Use lock files (package-lock.json, yarn.lock)

---

## 📊 Monitoring & Logging

### Logging
- [ ] Log authentication attempts (success and failure)
- [ ] Log authorization failures
- [ ] Log input validation failures
- [ ] Log security events (password changes, etc.)
- [ ] Don't log sensitive data
- [ ] Implement centralized logging
- [ ] Set log retention policies

### Monitoring
- [ ] Monitor for suspicious activity
- [ ] Set up alerts for security events
- [ ] Monitor failed login attempts
- [ ] Track API usage patterns
- [ ] Monitor for performance anomalies
- [ ] Implement real-time threat detection

### Error Handling
- [ ] Implement proper error handling
- [ ] Don't expose stack traces to users
- [ ] Log errors securely
- [ ] Use error tracking tools (Sentry, Rollbar)
- [ ] Don't reveal system information in error messages

---

## ⚖️ Compliance & Privacy

### GDPR Compliance (if applicable)
- [ ] Obtain explicit user consent
- [ ] Implement right to access data
- [ ] Implement right to deletion
- [ ] Implement data portability
- [ ] Maintain data processing records
- [ ] Appoint Data Protection Officer (if required)

### General Privacy
- [ ] Create and display privacy policy
- [ ] Implement cookie consent (if required)
- [ ] Allow users to download their data
- [ ] Allow users to delete their accounts
- [ ] Minimize data collection
- [ ] Anonymize analytics data

### Security Policies
- [ ] Create incident response plan
- [ ] Conduct regular security audits
- [ ] Perform penetration testing
- [ ] Train team on security best practices
- [ ] Implement vulnerability disclosure program
- [ ] Create security documentation

---

## 🔍 Testing & Validation

### Security Testing
- [ ] Perform regular vulnerability scans
- [ ] Conduct penetration testing
- [ ] Test for OWASP Top 10 vulnerabilities
- [ ] Perform code security reviews
- [ ] Test authentication and authorization
- [ ] Validate input validation mechanisms

### Automated Testing
- [ ] Implement security linting (ESLint security plugins)
- [ ] Use SAST (Static Application Security Testing)
- [ ] Use DAST (Dynamic Application Security Testing)
- [ ] Implement automated dependency scanning
- [ ] Add security tests to CI/CD pipeline

---

## 📝 Development Practices

### Code Security
- [ ] Follow secure coding guidelines
- [ ] Perform code reviews with security focus
- [ ] Use static analysis tools
- [ ] Implement pre-commit hooks for security checks
- [ ] Keep secrets out of version control
- [ ] Use environment variables for configuration

### Secrets Management
- [ ] Never commit secrets to version control
- [ ] Use .env files (add to .gitignore)
- [ ] Use secret management tools (AWS Secrets Manager, HashiCorp Vault)
- [ ] Rotate secrets regularly
- [ ] Use different secrets for different environments
- [ ] Implement secret scanning in CI/CD

---

## 🚨 Incident Response

### Preparation
- [ ] Create incident response plan
- [ ] Define roles and responsibilities
- [ ] Set up communication channels
- [ ] Document escalation procedures
- [ ] Maintain contact list

### Response
- [ ] Have rollback procedures ready
- [ ] Implement circuit breakers
- [ ] Set up emergency access procedures
- [ ] Document incident response steps
- [ ] Conduct post-incident reviews

---

## 📚 Resources

### OWASP Resources
- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/)
- [OWASP Testing Guide](https://owasp.org/www-project-web-security-testing-guide/)

### Security Tools
- [Snyk](https://snyk.io/) - Dependency scanning
- [OWASP ZAP](https://www.zaproxy.org/) - Security testing
- [npm audit](https://docs.npmjs.com/cli/v8/commands/npm-audit) - Vulnerability scanning
- [SonarQube](https://www.sonarqube.org/) - Code quality & security
- [Mozilla Observatory](https://observatory.mozilla.org/) - Security headers testing

### Learning Resources
- [PortSwigger Web Security Academy](https://portswigger.net/web-security)
- [OWASP WebGoat](https://owasp.org/www-project-webgoat/)
- [HackerOne Resources](https://www.hackerone.com/resources)

---

## ✅ Quick Security Audit

Run this checklist before deploying to production:

```bash
1. [ ] All secrets removed from code
2. [ ] HTTPS enabled
3. [ ] Security headers configured
4. [ ] Input validation implemented
5. [ ] Authentication & authorization tested
6. [ ] Rate limiting enabled
7. [ ] CORS configured properly
8. [ ] Dependencies updated and audited
9. [ ] Logging and monitoring active
10. [ ] Backups configured and tested
```

---

**Remember**: Security is not a one-time task—it's an ongoing process! 🔒

Review this checklist regularly and stay updated on emerging security threats.
