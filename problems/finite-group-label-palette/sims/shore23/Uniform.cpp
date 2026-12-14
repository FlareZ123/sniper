#include "algebra.hpp"
struct Gen{U s;int credit,par,ext,pos,flags;};
vector<Gen> gens(int L){set<tuple<U,int,int,int,int,int>> gset;for(int a=0;a<=5;a++)for(int b=0;b<=5;b++)for(int c=0;c<=5;c++){V v={a,b,c};int m=mass(v),rows=(a>0)+(b>0)+(c>0);if(m<2)continue;if(m==2&&rows!=2)continue;if(L>=0&&m==3&&v!=V{1,1,1})continue;
V cr{},ex{};int dom=0;for(int i=0;i<3;i++){cr[i]=min({3,v[i],m-v[i]});ex[i]=m>=3?min(2,v[i]):0;if(m>=3&&v[i]>0&&v[i]>=m-v[i])dom|=1<<i;}int parity=(a&1)|((b&1)<<1)|((c&1)<<2);bool high=*max_element(v.begin(),v.end())>=3;
for(int p=0;p<2;p++){U s=group(v,p);int pos=m==2&&p==0?(a==0?4:b==0?2:1):0;if(s==FULL)continue;
 if(L<0||!(dom&L))gset.emplace(s,cid(cr,4),parity,cid(ex,3),pos,(m>=3?1:0)|(high?2:0));
 if(L>=0&&rows==1&&m>=4&&m%2==0)gset.emplace(s,cid(cr,4),parity,0,0,(high?2:0));
}}vector<Gen> gen;for(auto [s,c,p,e,b,f]:gset)gen.push_back({s,c,p,e,b,f});return gen;}
map<U,int> close(int L){auto gen=gens(L);unordered_set<uint64_t> seen;vector<uint64_t> todo;auto pack=[](U s,int c,int p,int e,int b,int f){return (uint64_t(s)<<19)|(f<<17)|(e<<12)|(b<<9)|(c<<3)|p;};auto add=[&](uint64_t k){if(seen.insert(k).second)todo.push_back(k);};add(pack(1,0,0,0,0,0));unordered_map<U,vector<U>> transitions;map<U,int> eligible;
for(size_t i=0;i<todo.size();i++){auto x=todo[i];U s=x>>19;int c=(x>>3)&63,p=x&7,e=(x>>12)&31,b=(x>>9)&7,f=(x>>17)&3;
 bool act=true,credit=true;int ee=e,cc=c;for(int r=0;r<3;r++){if(ee%3+__builtin_popcount(b&(r==0?3:r==1?5:6))<2)act=false;ee/=3;if(L<0?cc%4<2:cc%4!=((L>>r)&1?2:3))credit=false;cc/=4;}
 if(credit&&p==0&&act&&(f&1))eligible[s]|=1<<(f>>1);
 auto it=transitions.find(s);if(it==transitions.end()){vector<U> v;for(auto g:gen)v.push_back(sum(s,g.s));it=transitions.emplace(s,move(v)).first;}for(int k=0;k<(int)gen.size();k++){U t=it->second[k];if(t==FULL)continue;auto g=gen[k];add(pack(t,addc[c][g.credit],p^g.par,adde[e][g.ext],b|g.pos,f|g.flags));}}
cout<<"L="<<L<<" gen="<<gen.size()<<" states="<<seen.size()<<" masks="<<transitions.size()<<" eligible="<<eligible.size()<<endl;return eligible;}
int main(){init();auto B=close(-1);map<U,int>A;for(int L=0;L<8;L++)for(auto [s,f]:close(L))A[s]|=f;cout<<"A="<<A.size()<<" B="<<B.size()<<endl;set<U>a,b;int n=0,ha=0,hb=0;for(auto [s,f]:A)for(auto [t,g]:B)if(sumraw(s,t)!=FULL){n++;a.insert(s);b.insert(t);ha+=(f&2)>0;hb+=(g&2)>0;cout<<"failure "<<s<<" "<<t<<" flags "<<f<<" "<<g<<" sizes "<<__builtin_popcount(s)<<" "<<__builtin_popcount(t)<<"\n";}cout<<"bad pairs="<<n<<" A masks="<<a.size()<<" B masks="<<b.size()<<" high A="<<ha<<" high B="<<hb<<"\n";
assert(A.size()==113&&B.size()==401&&n==20&&a.size()==6&&b.size()==9&&ha==0&&hb==0);
assert((a==set<U>{1290409,3278693,58066515,58066807,65605047,329886131}));
assert((b==set<U>{1290409,3278693,22285529,28378025,50755075,58066515,58066547,58066643,58074707}));
for(auto s:a)for(int j=1;j<32;j++)assert(tr(s,j)!=s);for(auto s:b)for(int j=1;j<32;j++)assert(tr(s,j)!=s);
}
