// week15_3_typing_game_???
// 修改自 week15_2_typing_game_gravity_vy_098
// 會有很多水果飛起來，模仿 keyboard ninja 鍵盤忍者
void setup() {
  size(600, 500);
}
float fruitX = 100, fruitY = 400, vx = 6, vy = -25;
void draw() {
  background(0);
  fill(#FC1414);
  fruitX += vx;  // 位置，受速度影響
  fruitY += vy;
  vy += 0.98;    // 速度，會受到「加速度」gravity重力加速度
  ellipse(fruitX, fruitY, 60, 60);  // 會飛的水果
  if (fruitY > 500+30) restartFruit();
}
void restartFruit() {
  fruitX = random(100, 500);  // 亂數決定位置
  fruitY = 500+30;            // 地平面以下往上
  vx = random(3, 6);
  if (fruitX > 300) vx = -vx;
  vy = random(-24, -30);
}
