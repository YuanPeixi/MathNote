# 求解

已知：
\[
f(2)=\frac{1}{2}, \quad f'(2)=0, \quad \int_{0}^{2} f(x)\,dx=1
\]
求
\[
I = \int_{0}^{1} x^2\,f''(2x)\,dx
\]

---

## 步骤一：设未知数，变换积分

令 \( u = 2x \)，则 \( x = \frac{u}{2} \)，当 \( x=0 \) 时 \( u=0 \)；当 \( x=1 \) 时 \( u=2 \)。
\[
dx = \frac{du}{2}
\]
\[
I = \int_{x=0}^{x=1} x^2\,f''(2x)\,dx = \int_{u=0}^{u=2} \left(\frac{u}{2}\right)^2 f''(u) \cdot \frac{du}{2}
= \int_{0}^{2} \frac{u^2}{4} \cdot f''(u) \cdot \frac{du}{2}
= \int_{0}^{2} \frac{u^2}{8} f''(u) du
\]

即
\[
I = \frac{1}{8}\int_{0}^{2} u^2 f''(u)\,du
\]

---

## 步骤二：分部积分

考虑 \(\int u^2 f''(u) du\)，令
- \( u^2 \) 做 \( u \) 的函数，
- \( f''(u) \) 为被积式。

用分部积分公式:
\[
\int_{a}^{b} u^2 f''(u)\,du = \left[ u^2 f'(u) \right]_a^b - \int_{a}^{b} 2u f'(u)\,du
\]

再对 \(\int 2u f'(u)\,du\) 用分部积分：

\[
\int 2u f'(u) du = 2 \int u f'(u) du
= 2 \left( [u f(u)]_a^b - \int f(u) du \right )
= [2u f(u)]_a^b - 2 \int f(u) du
\]

---

## 步骤三：整理求值区间

带入 \( a=0,\ b=2 \)：
\[
\int_{0}^{2} u^2 f''(u) du
= [u^2 f'(u)]_0^2 - \left[ 2u f(u) \right]_0^2 + 2\int_0^2 f(u) du
\]

---

## 步骤四：将所有项带回 I 表达式

\[
I = \frac{1}{8}\int_{0}^{2} u^2 f''(u)\,du
= \frac{1}{8} \left( [u^2 f'(u)]_0^2 - [2u f(u)]_0^2 + 2\int_0^2 f(u) du \right )
\]

---

## 步骤五：用题目条件代入

已知
- \( f(2) = \frac{1}{2} \)
- \( f'(2) = 0 \)
- \( \int_{0}^{2} f(u) du = 1 \)

又 \( f(0), f'(0) \) 未知，记作 \( a = f(0),\ b = f'(0) \)。

代入各项：

1. \( [u^2 f'(u)]_0^2 = 2^2 f'(2) - 0^2 f'(0) = 4 \cdot 0 - 0 = 0 \)
2. \( [2u f(u)]_0^2 = 2\times2 f(2) - 2\times 0 f(0) = 4 \times \frac{1}{2} - 0 = 2 \)
3. \( 2\int_{0}^{2} f(u) du = 2 \times 1 = 2 \)

所以：
\[
I = \frac{1}{8} (0 - 2 + 2 ) = \frac{1}{8} \times 0 = 0
\]

---

## 最终答案

\[
\boxed{0}
\]