# ══════════════════════════════════════════════════════════════
# VON Ride App — Dockerfile
# ✅ No Flutter build inside Docker (that was causing the crash)
# ✅ Just copies pre-built web files and serves with Nginx
# ✅ Runs perfectly on Render free tier
# ══════════════════════════════════════════════════════════════

FROM nginx:1.25-alpine

# Remove default nginx page
RUN rm -f /etc/nginx/conf.d/default.conf

# Copy our nginx config
COPY nginx.conf /etc/nginx/conf.d/app.conf

# Copy the pre-built Flutter web output
# (you build this locally with: flutter build web --release)
COPY build/web /usr/share/nginx/html

# Render uses port 10000
EXPOSE 10000

CMD ["nginx", "-g", "daemon off;"]
