import os
import logging
from Net.builder import *
from Article.builder import *
from Message.builder import *
from Event.filter import *
from Event.events import EventAt
from Event.dispatcher import on

logger = logging.getLogger(__name__)

class CommonAddons:
    def __init__(self):
        self.name = "自定义包体插件"

    def handle(self, event: EventAt, **kwargs):
        logger.info(f"收到事件: {event.message_id}")

    def register(self):
        #这里进行事件注册与过滤
        white_list = [62856277]
        filter = WhiteListUserIdFilter(white_list)
        on("other", filter)(self.handle)