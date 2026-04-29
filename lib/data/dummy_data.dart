import '../models/user_model.dart';
import '../models/category_model.dart';
import '../models/ai_tool_model.dart';

class DummyData {
  static final UserModel currentUser = UserModel(
    id: 'u1',
    name: 'Sohaib',
    email: 'sohaib@example.com',
  );

  static final List<CategoryModel> categories = [
    CategoryModel(id: 'c1', name: 'Chat'),
    CategoryModel(id: 'c2', name: 'Image'),
    CategoryModel(id: 'c3', name: 'Coding'),
    CategoryModel(id: 'c4', name: 'Productivity'),
    CategoryModel(id: 'c5', name: 'Video'),
    CategoryModel(id: 'c6', name: 'Audio'),
  ];

  static final List<AIToolModel> tools = [
    AIToolModel(
      id: 't1',
      name: 'ChatGPT',
      categoryId: 'c1',
      description: 'Advanced conversational AI by OpenAI. Great for general knowledge, writing, and brainstorming.',
      url: 'https://chat.openai.com',
    ),
    AIToolModel(
      id: 't2',
      name: 'Claude',
      categoryId: 'c1',
      description: 'Helpful, honest, and harmless AI assistant by Anthropic. Excellent for large context parsing.',
      url: 'https://claude.ai',
    ),
    AIToolModel(
      id: 't3',
      name: 'Midjourney',
      categoryId: 'c2',
      description: 'Generates stunning and highly artistic images from text prompts.',
      url: 'https://midjourney.com',
    ),
    AIToolModel(
      id: 't4',
      name: 'DALL-E 3',
      categoryId: 'c2',
      description: 'OpenAI\'s image generator, seamlessly integrated with ChatGPT for prompt refinement.',
      url: 'https://openai.com/dall-e-3',
    ),
    AIToolModel(
      id: 't5',
      name: 'GitHub Copilot',
      categoryId: 'c3',
      description: 'Your AI pair programmer. Suggests code and entire functions in real-time.',
      url: 'https://github.com/features/copilot',
    ),
    AIToolModel(
      id: 't6',
      name: 'Cursor',
      categoryId: 'c3',
      description: 'The AI-first code editor. Built to make you extraordinarily productive.',
      url: 'https://cursor.sh',
    ),
    AIToolModel(
      id: 't7',
      name: 'Notion AI',
      categoryId: 'c4',
      description: 'Access the limitless power of AI, right inside Notion. Work faster and write better.',
      url: 'https://notion.so/product/ai',
    ),
    AIToolModel(
      id: 't8',
      name: 'Gamma',
      categoryId: 'c4',
      description: 'A new medium for presenting ideas, powered by AI. Create beautiful, engaging content with none of the formatting and design work.',
      url: 'https://gamma.app',
    ),
    AIToolModel(
      id: 't9',
      name: 'Runway',
      categoryId: 'c5',
      description: 'Advancing creativity with artificial intelligence. Generate and edit videos with AI.',
      url: 'https://runwayml.com',
    ),
    AIToolModel(
      id: 't10',
      name: 'HeyGen',
      categoryId: 'c5',
      description: 'Produce studio-quality videos with AI-generated avatars and voices.',
      url: 'https://heygen.com',
    ),
    AIToolModel(
      id: 't11',
      name: 'ElevenLabs',
      categoryId: 'c6',
      description: 'The most realistic and versatile AI speech software, ever.',
      url: 'https://elevenlabs.io',
    ),
    AIToolModel(
      id: 't12',
      name: 'Suno',
      categoryId: 'c6',
      description: 'Create original songs in seconds using AI. Generate music with vocals and instruments.',
      url: 'https://suno.com',
    ),
    AIToolModel(
      id: 't13',
      name: 'Perplexity',
      categoryId: 'c1',
      description: 'AI-powered search engine that provides cited answers to complex questions.',
      url: 'https://perplexity.ai',
    ),
    AIToolModel(
      id: 't14',
      name: 'Canva Magic Studio',
      categoryId: 'c2',
      description: 'All the power of AI, all in one place. Magic Design, Magic Switch, and more.',
      url: 'https://canva.com',
    ),
  ];
}