'use client';

import useContent from '@/hooks/useContent';
import SectionCard from '@/components/ui/Card';

export default function LabimotionSection() {
  const { content, isLoading } = useContent({
    apiKey: 'labimotion-section',
    fallbackKey: 'labimotionSection'
  });

  return (
    <SectionCard
      content={content}
      isLoading={isLoading}
      sectionId="labimotioncard"
      headingAria="LabIMotion Heading"
      buttonAria="Explore LabIMotion documentation"
      featuresAria="LabIMotion features"
      borderClass="border-[#2495cf]"
      bgClass="bg-[#2495cf]"
      leftSideClass=""
    />
  );
}
