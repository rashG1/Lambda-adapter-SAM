declare module '@awsguru/aws-lambda-adapter' {
  import { Express } from 'express';
  export function startServer(app: Express): any;
}
