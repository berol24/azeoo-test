import React, { useState, useEffect } from 'react';
import {
  View,
  Text,
  TextInput,
  Button,
  StyleSheet,
} from 'react-native';
import AsyncStorage from '@react-native-async-storage/async-storage';
import { NavigationContainer } from '@react-navigation/native';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';

const Tab = createBottomTabNavigator();

type UserIdScreenProps = {
  onUserIdChange: (id: string) => void;
};

const UserIdScreen: React.FC<UserIdScreenProps> = ({ onUserIdChange }) => {
  const [userId, setUserId] = useState<string>('');

  const saveUserId = async () => {
    await AsyncStorage.setItem('userId', userId);
    onUserIdChange(userId);
  };

  return (
    <View style={styles.container}>
      <Text>Entrez User ID (1 ou 3)</Text>
      <TextInput
        style={styles.input}
        value={userId}
        onChangeText={setUserId}
        keyboardType="numeric"
      />
      <Button title="Sauvegarder" onPress={saveUserId} />
    </View>
  );
};

type ProfileScreenProps = {
  userId: string;
};

const ProfileScreen: React.FC<ProfileScreenProps> = ({ userId }) => {
  return (
    <View style={styles.container}>
      <Text>Profil User ID: {userId}</Text>
      <Text>🚧 Ici ira l\'écran Flutter du SDK (intégration native à faire).</Text>
    </View>
  );
};

const App: React.FC = () => {
  const [currentUserId, setCurrentUserId] = useState<string>('1');

  useEffect(() => {
    loadUserId();
  }, []);

  const loadUserId = async () => {
    const id = await AsyncStorage.getItem('userId');
    if (id) setCurrentUserId(id);
  };

  return (
    <NavigationContainer>
      <Tab.Navigator>
        <Tab.Screen name="UserId">
          {props => (
            <UserIdScreen
              {...props}
              onUserIdChange={setCurrentUserId}
            />
          )}
        </Tab.Screen>
        <Tab.Screen name="Profile">
          {props => (
            <ProfileScreen
              {...props}
              userId={currentUserId}
            />
          )}
        </Tab.Screen>
      </Tab.Navigator>
    </NavigationContainer>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    padding: 20,
    justifyContent: 'center',
  },
  input: {
    borderWidth: 1,
    padding: 10,
    marginVertical: 10,
  },
});

export default App;
