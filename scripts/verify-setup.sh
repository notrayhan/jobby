#!/usr/bin/env bash
# verify-setup.sh — Diagnostic script for Jobby & Leety workspace setup

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== Jobby Workspace Diagnostic Check ===${NC}\n"

ERRORS=0
WARNINGS=0

# 1. Check application_profile.md
if [ -f "application_profile.md" ]; then
    if grep -Eq "\[Your Name\]|\[e\.g\.|\[List any" application_profile.md; then
        echo -e "${RED}✗ application_profile.md still contains template placeholders.${NC}"
        echo -e "  Complete setup first: say ${YELLOW}\"grill me on my application profile\"${NC} in your CLI, or fill the profile manually."
        ERRORS=$((ERRORS + 1))
    else
        echo -e "${GREEN}✓ application_profile.md found.${NC}"
    fi
else
    echo -e "${RED}✗ application_profile.md is missing.${NC}"
    echo -e "  Run: ${YELLOW}cp templates/application_profile.template.md application_profile.md${NC} and fill in your details."
    ERRORS=$((ERRORS + 1))
fi

# 2. Check applications.json
if [ -f "applications.json" ]; then
    if python3 -c "import json; d=json.load(open('applications.json')); assert isinstance(d, dict) and isinstance(d.get('applications'), list)" > /dev/null 2>&1; then
        echo -e "${GREEN}✓ applications.json found and contains valid JSON with an 'applications' list.${NC}"
    else
        echo -e "${RED}✗ applications.json is invalid or missing a top-level 'applications' list.${NC}"
        ERRORS=$((ERRORS + 1))
    fi
else
    echo -e "${RED}✗ applications.json is missing.${NC}"
    echo -e "  Run: ${YELLOW}cp templates/applications.template.json applications.json${NC}"
    ERRORS=$((ERRORS + 1))
fi

# 3. Check Base_Resume.pdf
if [ -f "Base_Resume.pdf" ]; then
    echo -e "${GREEN}✓ Base_Resume.pdf found in workspace root.${NC}"
else
    echo -e "${YELLOW}! Base_Resume.pdf is missing.${NC}"
    echo -e "  Place your 1-page baseline PDF resume in the root folder as ${YELLOW}Base_Resume.pdf${NC} for automated portal uploads."
    WARNINGS=$((WARNINGS + 1))
fi

# 4. Check core workspace files
if [ -f "opencode.jsonc" ] && [ -f "AGENTS.md" ] && [ -f ".opencode/skills/job-search/SKILL.md" ] && [ -f ".opencode/skills/application-submit/SKILL.md" ] && [ -f ".opencode/skills/interview-coach/SKILL.md" ] && [ -f ".opencode/skills/profile-grill/SKILL.md" ] && [ -f ".opencode/skills/resume-coach/SKILL.md" ] && [ -f ".opencode/skills/inbox-watcher/SKILL.md" ] && [ -f ".opencode/agents/jobby.md" ] && [ -f ".opencode/agents/appsy.md" ] && [ -f ".opencode/agents/resy.md" ] && [ -f ".opencode/agents/leety.md" ] && [ -f ".opencode/agents/maily.md" ]; then
    echo -e "${GREEN}✓ Core config, agent, and skill files found.${NC}"
else
    echo -e "${RED}✗ One or more core workspace files are missing.${NC}"
    echo -e "  Expected opencode.jsonc, AGENTS.md, .opencode/skills/, and .opencode/agents/ files."
    ERRORS=$((ERRORS + 1))
fi

# 5. Check git status / .gitignore protection
if [ -f ".gitignore" ]; then
    if grep -q "application_profile.md" .gitignore && grep -q "applications.json" .gitignore; then
        echo -e "${GREEN}✓ .gitignore properly protects personal profile and application tracker.${NC}"
    else
        echo -e "${RED}✗ .gitignore is missing protection for personal data files!${NC}"
        ERRORS=$((ERRORS + 1))
    fi
fi

echo ""
if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}All checks passed! You are ready to run OpenCode with Jobby and Leety.${NC}"
elif [ $ERRORS -eq 0 ]; then
    echo -e "${YELLOW}Workspace setup is functional with $WARNINGS warning(s). See suggestions above.${NC}"
else
    echo -e "${RED}Workspace setup incomplete. Please resolve the $ERRORS error(s) above before running.${NC}"
    exit 1
fi
