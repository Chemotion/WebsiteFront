'use client';

import useContent from '@/hooks/useContent';
import SubHero from '@/components/ui/SubHero';

export default function LabimotionHero() {
  const { content, isLoading } = useContent({
    apiKey: 'labimotion-section',
    fallbackKey: 'labimotionSection'
  });

  return <SubHero sectionId="labimotion" textClass="text-[#2495cf]" content={content} isLoading={isLoading} />;
}
