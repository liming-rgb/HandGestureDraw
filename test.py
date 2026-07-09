import cv2
import mediapipe
import time

# 总结类型
# process函数返回的结果result类型是一个object对象
# results.multi_hand_landmarks类型是一个list 
# results.multi_hand_landmarks[0]是一个object对象
# results.multi_hand_landmarks[0].landmark是一个list
# results.multi_hand_landmarks[0].landmark[0]是一个object对象
# results.multi_hand_landmarks[0].landmark[0].x是一个float类型

cap = cv2.VideoCapture(0)
mpHands = mediapipe.solutions.hands
hands = mpHands.Hands()
mpDraw = mediapipe.solutions.drawing_utils
prev_time = 0

while cap.isOpened():
    ret, frame = cap.read()
    if ret:
        img = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
        print(frame.shape)
        print(frame.dtype)
        results = hands.process(img)
        print(results)

        if results.multi_hand_landmarks:
            hand_nums = len(results.multi_hand_landmarks)
            if hand_nums == 2:
                print("results类型", type(results))
                print("multi_hand_landmarks类型:", type(results.multi_hand_landmarks))
                print("hand_landmarks类型:", type(results.multi_hand_landmarks[0]))
                print(results.multi_hand_landmarks[1].landmark[11].x)
            for hand_landmarks in results.multi_hand_landmarks:
                mpDraw.draw_landmarks(frame, hand_landmarks, mpHands.HAND_CONNECTIONS)

        # 计算并显示帧率
        curr_time = time.time()
        fps = 1 / (curr_time - prev_time) if prev_time != 0 else 0
        prev_time = curr_time
        cv2.putText(frame, f'FPS: {int(fps)}', (10, 30),
                    cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 255, 0), 2)

        cv2.imshow("Hand Tracking", frame)

    if cv2.waitKey(1) == ord('q'):
        break
