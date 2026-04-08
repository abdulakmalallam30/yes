FROM nginx:alpine

COPY love_for_your_lover /usr/share/nginx/html

EXPOSE 10000

CMD ["nginx", "-g", "daemon off;"]
