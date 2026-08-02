import pygame
import typing
from logger import log_state
from constants import SCREEN_HEIGHT, SCREEN_WIDTH

def main() -> None:
    pygame.init()
    screen = pygame.display.set_mode((SCREEN_WIDTH, SCREEN_HEIGHT))   

if __name__ == "__main__":
    main()
