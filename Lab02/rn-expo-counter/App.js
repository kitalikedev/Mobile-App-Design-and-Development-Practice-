import React, { useEffect, useRef, useState } from 'react';
import { StyleSheet, Text, TouchableOpacity, View } from 'react-native';

export default function App() {
  const [count, setCount] = useState(0);
  const timerRef = useRef(null);

  const stopRepeat = () => {
    if (timerRef.current) {
      clearInterval(timerRef.current);
      timerRef.current = null;
    }
  };

  useEffect(() => stopRepeat, []);

  const startIncrement = () => {
    stopRepeat();
    timerRef.current = setInterval(() => {
      setCount((prev) => prev + 1);
    }, 100);
  };

  const startDecrement = () => {
    stopRepeat();
    timerRef.current = setInterval(() => {
      setCount((prev) => (prev > 0 ? prev - 1 : 0));
    }, 100);
  };

  return (
    <View style={styles.container}>
      <Text style={styles.header}>Lab 02 - React Native</Text>

      <Text style={styles.title}>Hello World - React Native</Text>
      <Text style={styles.student}>Đàm Huỳnh Hoài Nam - 24090022</Text>

      <Text style={styles.counter}>{count}</Text>

      <View style={styles.buttonRow}>
        <TouchableOpacity
          style={[
            styles.button,
            styles.secondaryButton,
            count === 0 && styles.disabledButton,
          ]}
          disabled={count === 0}
          onPress={() => setCount((prev) => (prev > 0 ? prev - 1 : 0))}
          onLongPress={startDecrement}
          onPressOut={stopRepeat}
          delayLongPress={350}
        >
          <Text style={styles.secondaryText}>−</Text>
        </TouchableOpacity>

        <TouchableOpacity
          style={[styles.button, styles.outlineButton]}
          onPress={() => setCount(0)}
        >
          <Text style={styles.outlineText}>Reset</Text>
        </TouchableOpacity>

        <TouchableOpacity
          style={[styles.button, styles.primaryButton]}
          onPress={() => setCount((prev) => prev + 1)}
          onLongPress={startIncrement}
          onPressOut={stopRepeat}
          delayLongPress={350}
        >
          <Text style={styles.primaryText}>+</Text>
        </TouchableOpacity>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#FFFFFF',
    alignItems: 'center',
    justifyContent: 'center',
    padding: 24,
  },
  header: {
    position: 'absolute',
    top: 60,
    fontSize: 18,
    fontWeight: '600',
    color: '#1E293B',
  },
  title: {
    fontSize: 24,
    fontWeight: 'bold',
    color: '#0F172A',
    textAlign: 'center',
  },
  student: {
    fontSize: 15,
    color: '#64748B',
    marginTop: 8,
    marginBottom: 36,
    textAlign: 'center',
  },
  counter: {
    fontSize: 64,
    fontWeight: 'bold',
    color: '#0F172A',
    marginBottom: 32,
  },
  buttonRow: {
    flexDirection: 'row',
    gap: 12,
  },
  button: {
    minWidth: 72,
    paddingVertical: 12,
    paddingHorizontal: 20,
    borderRadius: 24,
    alignItems: 'center',
    justifyContent: 'center',
  },
  primaryButton: {
    backgroundColor: '#2563EB',
  },
  primaryText: {
    color: '#FFFFFF',
    fontSize: 20,
    fontWeight: 'bold',
  },
  secondaryButton: {
    backgroundColor: '#DBEAFE',
  },
  disabledButton: {
    opacity: 0.45,
  },
  secondaryText: {
    color: '#1D4ED8',
    fontSize: 20,
    fontWeight: 'bold',
  },
  outlineButton: {
    borderWidth: 1,
    borderColor: '#CBD5E1',
    backgroundColor: '#FFFFFF',
  },
  outlineText: {
    color: '#334155',
    fontSize: 15,
    fontWeight: '600',
  },
});
