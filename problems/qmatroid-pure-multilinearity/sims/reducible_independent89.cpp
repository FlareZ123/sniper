// Independent exact quotient census; all arithmetic is in F2.
// g++ -O3 -std=c++17 reducible_independent89.cpp -o /tmp/q89 && /tmp/q89
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <queue>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using M=uint16_t;
constexpr M I=0x8421;
array<array<uint8_t,16>,65536> evals;
array<M,65536> inverses{},transpose{};
array<uint8_t,65536> rankv{};
vector<M> good, heads;
using B=array<M,4>;
uint64_t pack(B b){uint64_t k=0;for(int j=0;j<4;j++) k|=uint64_t(b[j])<<(16*j);return k;}
B unpack(uint64_t k){return {M(k),M(k>>16),M(k>>32),M(k>>48)};}
M mm(M a,M b){M z=0;for(int j=0;j<4;j++)z|=M(evals[a][(b>>(4*j))&15])<<(4*j);return z;}
array<M,16> all(B b){array<M,16>s{};for(int x=1;x<16;x++){int j=__builtin_ctz(x);s[x]=s[x^(1<<j)]^b[j];}return s;}
bool spread(B b){auto s=all(b);return all_of(s.begin()+1,s.end(),[](M m){return rankv[m]==4;});}
B normalize(array<M,16> s){B b{};for(M x:s){int k=x&15;if(k==1||k==2||k==4||k==8)b[__builtin_ctz(k)]=x;}assert(b[0]==I&&spread(b));return b;}
void init(){for(int a=0;a<65536;a++){
  uint16_t mask=1;for(int x=1;x<16;x++){int j=__builtin_ctz(x);evals[a][x]=evals[a][x^(1<<j)]^((a>>(4*j))&15);mask|=1u<<evals[a][x];}
  rankv[a]=__builtin_ctz((unsigned)__builtin_popcount(mask));
  for(int j=0;j<4;j++)for(int k=0;k<4;k++)if((a>>(4*j+k))&1)transpose[a]|=1u<<(4*k+j);
  if(rankv[a]==4){good.push_back(a);M ai=0;for(int x=1;x<16;x++){int y=evals[a][x];if((y&(y-1))==0)ai|=M(x)<<(4*__builtin_ctz(y));}inverses[a]=ai;}
 }
 assert(good.size()==20160);for(M a:good){assert(mm(a,inverses[a])==I&&mm(inverses[a],a)==I);if(rankv[a^I]==4)heads.push_back(a);}
}
unordered_set<uint64_t> enumerate(){array<vector<M>,3> col;for(M a:heads)for(int j=0;j<3;j++)if((a&15)==(2<<j))col[j].push_back(a);
 unordered_set<uint64_t> out;for(M a:col[0])for(M b:col[1]){if(rankv[a^b]!=4||rankv[a^b^I]!=4)continue;for(M c:col[2]){if(rankv[a^c]!=4||rankv[a^c^I]!=4||rankv[b^c]!=4||rankv[b^c^I]!=4||rankv[a^b^c]!=4||rankv[a^b^c^I]!=4)continue;B basis={I,a,b,c};assert(spread(basis));assert(out.insert(pack(basis)).second);}}
 cout<<"direct normalized spread count "<<out.size()<<"; pools "<<col[0].size()<<","<<col[1].size()<<","<<col[2].size()<<"\n";return out;
}
void orbit_check(unordered_set<uint64_t> remaining,const array<B,3>& reps){
 // Conjugation by the 12 elementary transvections generates GL(4,2).
 // Right normalization by every nonzero pencil member generates all S -> S a^-1.
 vector<M> trans;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j)trans.push_back(I^(1u<<(4*i+j)));
 for(int cl=0;cl<3;cl++){
  auto key=pack(normalize(all(reps[cl])));assert(remaining.erase(key)==1);queue<uint64_t> q;q.push(key);size_t n=1;
  while(!q.empty()){
   auto s=all(unpack(q.front()));q.pop();auto add=[&](array<M,16> t){auto k=pack(normalize(t));if(remaining.erase(k)){q.push(k);n++;}};
   for(M g:trans){array<M,16> t;for(int i=0;i<16;i++)t[i]=mm(mm(g,s[i]),g);add(t);}
   for(M a:s)if(a){array<M,16> t;for(int i=0;i<16;i++)t[i]=mm(s[i],inverses[a]);add(t);}
  }
  cout<<"orbit "<<cl<<" size "<<n<<"\n";
 }
 assert(remaining.empty());
}
void duals(B V,int cl){int count=0,minsum=999,surv=0;const M v1=transpose[V[0]],v2=transpose[V[1]],v3=transpose[V[2]],v4=transpose[V[3]];
 for(M a:heads)for(M b:heads){if(rankv[a^b]!=4||rankv[a^b^I]!=4)continue;M c=mm(inverses[v4],v1^mm(v2,a)^mm(v3,b));if(!spread({I,a,b,c}))continue;count++;
   M at=transpose[a],bt=transpose[b],ct=transpose[c];array<int,256>w{};int nr2=0;
   // Enumerate all 4096 full words in T0, not plane tests on normalized cosets.
   for(int f1=0;f1<16;f1++)for(int f2=0;f2<16;f2++)for(int f4=0;f4<16;f4++){
    int f8=evals[inverses[ct]][f1^evals[at][f2]^evals[bt][f4]];
    M word=f1|(f2<<4)|(f4<<8)|(f8<<12);assert(word==0||rankv[word]>=2);
    if(rankv[word]!=2)continue;nr2++;
    int u=f2^evals[V[1]][f1],v=f4^evals[V[2]][f1];w[u|(v<<4)]++;
   }
   assert(nr2==525&&w[0]==0);array<int,6>h{};for(int x=1;x<256;x++){assert(w[x]<=5);h[w[x]]++;}
   int remain=105,score=0;for(int i=0;i<6;i++){int take=min(remain,h[i]);score+=i*take;remain-=take;}assert(remain==0);minsum=min(minsum,score);
   if(score<=105){surv++;cout<<"survivor "<<cl<<" "<<a<<","<<b<<","<<c<<" score "<<score<<" histogram";for(int n:h)cout<<" "<<n;cout<<"\n";assert(cl==2&&a==55880&&b==42948&&c==19506);assert((h==array<int,6>{30,75,0,150,0,0}));}
 }
 cout<<"class "<<cl<<" duals "<<count<<" minimum "<<minsum<<" survivors "<<surv<<"\n";
 assert((count==array<int,3>{2713,1023,2723}[cl]));assert((minsum==array<int,3>{120,136,75}[cl]));assert(surv==(cl==2));
}
int main(){init();const array<B,3> reps={B{I,4698,9135,19475},B{I,4698,9135,19607},B{I,4699,9189,19506}};for(auto b:reps)assert(spread(b));orbit_check(enumerate(),reps);for(int i=0;i<3;i++)duals(reps[i],i);cout<<"PASS\n";}
