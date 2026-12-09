// Strict-margin replay of the pinned Critic star envelope.
// Compile in this directory: g++ -O3 -std=c++17 mixed_level_six_star_margin_agent27.cpp -o /tmp/star_margin
#define main critic_original_main
#include "mixed_level_six_star_discharge_critic.cpp"
#undef main
W min_num=1,min_den=1;
I minP=-1,minX=-1;
void check_margin(I P,I N){
 vector<Pt> h; h.reserve(P+1);
 for(I T=0;T<=P;T++){
   I Y=leaf(P,T,N); assert(Y>-100*M);
   while(h.size()>=2){auto a=h[h.size()-2],b=h.back();if((W)(b.y-a.y)*(T-b.x)<=(W)(Y-b.y)*(b.x-a.x))h.pop_back();else break;}
   h.push_back({T,Y});
 }
 auto chk=[&](W yn,W yd,I x){
   W num=(W)10*N*M*yd-((W)4*M*yd+5*yn)*9*(P+1),den=(W)9*(P+1)*M*yd;
   assert(10000*num>=den);
   W a=num,b=den;while(b){W t=a%b;a=b;b=t;}num/=a;den/=a;
   if(num*min_den<min_num*den){min_num=num;min_den=den;minP=P;minX=x;}
 };
 for(size_t i=0;i<h.size();i++){
   auto a=h[i]; if(5*a.x<=P+1){chk(a.y,1,a.x);}
   else {
     if(i>0){auto b=h[i-1];W den=(W)5*(a.x-b.x);W num=(W)b.y*den+(W)(a.y-b.y)*(P+1-5*b.x);chk(num,den,b.x);}
     break;
   }
 }
}
void printW(W x){if(x<0){cout<<'-';x=-x;}if(x>=10)printW(x/10);cout<<(char)('0'+x%10);}
int main(){ constexpr I N=10000;for(I P=4500;P<7500;P++)check_margin(P,N);cout<<"minimum margin ";printW(min_num);cout<<'/';printW(min_den);cout<<" P "<<minP<<" x "<<minX<<" approx "<<(long double)min_num/(long double)min_den<<"\nPASS\n"; }
