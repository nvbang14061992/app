import { Controller, Get } from '@nestjs/common';
import { AppService } from './app.service';
import { Public } from './common/decorators/public.decorator';
import { Throttle } from '@nestjs/throttler';
import { MessageResponse } from './common/decorators/message-response.decorator';

@Controller()
export class AppController {
  constructor(private readonly appService: AppService) {}

  @Get()
  @MessageResponse('Welcome to server message!')
  @Public()
  @Throttle({})
  getHello(): string {
    return this.appService.getHello();
  }
}
