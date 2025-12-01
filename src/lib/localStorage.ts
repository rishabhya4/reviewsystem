export interface Review {
    id: string;
    username: string;
    comment: string;
    rating: number;
    created_at: string;
}

const STORAGE_KEY = 'reviews';

// Get all reviews from localStorage
export const getReviews = (): Review[] => {
    try {
        const data = localStorage.getItem(STORAGE_KEY);
        return data ? JSON.parse(data) : [];
    } catch (error) {
        console.error('Error reading from localStorage:', error);
        return [];
    }
};

// Add a new review to localStorage
export const addReview = (username: string, comment: string, rating: number): Review => {
    const reviews = getReviews();
    const newReview: Review = {
        id: crypto.randomUUID(),
        username,
        comment,
        rating,
        created_at: new Date().toISOString(),
    };

    reviews.unshift(newReview);
    localStorage.setItem(STORAGE_KEY, JSON.stringify(reviews));

    return newReview;
};
