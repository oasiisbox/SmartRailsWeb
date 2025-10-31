# Security Policy

## Supported Versions

We release patches for security vulnerabilities. Which versions are eligible for receiving such patches depends on the CVSS v3.0 Rating:

| Version | Supported          |
| ------- | ------------------ |
| 1.x.x   | :white_check_mark: |
| < 1.0   | :x:                |

## Reporting a Vulnerability

We take the security of SmartRailsWeb seriously. If you believe you have found a security vulnerability, please report it to us as described below.

### Where to Report

**Please do NOT report security vulnerabilities through public GitHub issues.**

Instead, please report them via email to: **security@smartrailsweb.com**

### What to Include

Please include the following information in your report:

- Type of issue (e.g., buffer overflow, SQL injection, cross-site scripting, etc.)
- Full paths of source file(s) related to the manifestation of the issue
- The location of the affected source code (tag/branch/commit or direct URL)
- Any special configuration required to reproduce the issue
- Step-by-step instructions to reproduce the issue
- Proof-of-concept or exploit code (if possible)
- Impact of the issue, including how an attacker might exploit it

### What to Expect

- **Acknowledgment**: You should receive an acknowledgment of your report within 48 hours.
- **Communication**: We'll keep you informed about our progress in fixing the vulnerability.
- **Timeline**: We aim to fix critical vulnerabilities within 7 days and other issues within 30 days.
- **Credit**: We'll publicly acknowledge your responsible disclosure, unless you prefer to remain anonymous.

## Security Measures

### Current Security Features

SmartRailsWeb implements the following security measures:

#### Application Security
- **HTTPS/SSL**: Forced SSL in production
- **CSRF Protection**: Enabled by default
- **Security Headers**: X-Frame-Options, X-Content-Type-Options, X-XSS-Protection, etc.
- **SQL Injection Protection**: ActiveRecord parameter binding
- **Mass Assignment Protection**: Strong Parameters
- **Session Security**: Secure, HTTP-only cookies
- **Rate Limiting**: Rack::Attack configuration
- **Authentication**: Secure password hashing with bcrypt
- **Authorization**: Role-based access control with Pundit

#### Dependency Security
- **Automated Scanning**: Bundler Audit for Ruby gems
- **CI/CD Checks**: Security scans on every pull request
- **Regular Updates**: Dependabot for automated dependency updates

#### Code Security
- **Static Analysis**: Brakeman security scanner
- **Code Review**: Required for all changes
- **Linting**: RuboCop for code quality

### Security Best Practices

When contributing to SmartRailsWeb, please follow these security best practices:

#### 1. Authentication & Authorization
```ruby
# Always use strong parameters
def user_params
  params.require(:user).permit(:email, :name)
end

# Always check authorization
authorize @user
```

#### 2. Database Queries
```ruby
# Good - Use parameterized queries
User.where(email: params[:email])

# Bad - Don't use string interpolation
User.where("email = '#{params[:email]}'")
```

#### 3. File Uploads
```ruby
# Validate file types
def valid_image?
  file.content_type.in?(%w[image/jpeg image/png image/gif])
end

# Use content_type validation
validates :image, content_type: ['image/png', 'image/jpeg']
```

#### 4. Secrets Management
```ruby
# Good - Use Rails credentials or environment variables
secret_key = Rails.application.credentials.stripe[:secret_key]
api_key = ENV['API_KEY']

# Bad - Never hardcode secrets
api_key = "sk_live_123456789"
```

#### 5. Output Encoding
```erb
<!-- Good - Automatically escaped -->
<%= @user.name %>

<!-- Bad - Raw output (only if necessary and sanitized) -->
<%== sanitize(@user.bio) %>
```

## Security Checklist for Pull Requests

Before submitting a pull request, ensure:

- [ ] No hardcoded credentials or API keys
- [ ] All user inputs are validated and sanitized
- [ ] SQL queries use parameter binding
- [ ] File uploads are validated (type, size)
- [ ] Authentication and authorization checks are in place
- [ ] Security headers are properly configured
- [ ] Sensitive data is encrypted at rest and in transit
- [ ] Error messages don't leak sensitive information
- [ ] Rate limiting is considered for API endpoints
- [ ] Brakeman scan passes with no new warnings
- [ ] Bundle audit shows no vulnerable dependencies

## Known Security Considerations

### Rate Limiting

Rate limiting is configured via Rack::Attack. Current limits:

- 60 requests per minute per IP for general requests
- 5 login attempts per 20 seconds per email
- 1000 requests per hour per IP

### Session Management

- Sessions expire after 120 minutes of inactivity
- Session cookies are secure and HTTP-only
- Session IDs are regenerated on login

### Password Policy

- Minimum length: 12 characters
- Must include: uppercase, lowercase, numbers, special characters
- Passwords are hashed using bcrypt (cost factor: 12)

### CORS Policy

CORS is configured to allow requests only from trusted domains. See `config/initializers/cors.rb` for details.

## Security Audits

We conduct regular security audits:

- **Automated**: Every commit (CI/CD pipeline)
- **Manual Code Review**: Every pull request
- **Dependency Audit**: Weekly automated scans
- **Penetration Testing**: Annually by third-party

## Security Resources

- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [Rails Security Guide](https://guides.rubyonrails.org/security.html)
- [Ruby Security Best Practices](https://www.ruby-lang.org/en/security/)

## Contact

For any security-related questions or concerns:

- Email: security@smartrailsweb.com
- PGP Key: [Available on request]

---

**Thank you for helping keep SmartRailsWeb and our users safe!**
