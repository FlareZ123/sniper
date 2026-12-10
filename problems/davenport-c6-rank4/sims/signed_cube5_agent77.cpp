// Agent 77: exact necessary signed Boolean-kernel classification, k=5.
// No external libraries or field-search heuristics.
// g++ -O3 -std=c++17 signed_cube5_agent77.cpp -o signed_cube5
// ./signed_cube5
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
int p;
int rem(int x){ x%=p;return x<0?x+p:x;}
struct Outside{U support,neg;};
struct Form{U dom,one;};
struct Basis{
 U b[32]{};
 bool add(U x){while(x){int i=31-__builtin_clz(x); if(b[i])x^=b[i];else{b[i]=x;return true;}}return false;}
 bool has(U x)const{while(x){int i=31-__builtin_clz(x);if(b[i])x^=b[i];else return false;}return true;}
};
struct Domain{U inter=~0u;Basis b;};
struct Counts{uint64_t outside=0,inside=0,join=0,parity=0,sign=0,closed=0,moment=0;};
vector<Form> forms;
unordered_map<U,Domain> cache;
void make_forms(){
 forms.clear();cache.clear();
 int tot=p*p*p*p*p;
 for(int a=0;a<tot;a++){
   int t=a,v[5];for(int i=0;i<5;i++){v[i]=t%p;t/=p;}
   U d=0,o=0;
   for(int x=0;x<32;x++){
     int s=0;for(int i=0;i<5;i++)if(x>>i&1)s+=v[i];
     s%=p;if(s<=1)d|=1u<<x;if(s==1)o|=1u<<x;
   }
   forms.push_back({d,o});
 }
}
void filter(U S,U neg,Counts& c){
 auto it=cache.find(S);
 if(it==cache.end()){
   Domain d;
   for(auto f:forms)if((S&~f.dom)==0){d.inter&=f.dom;d.b.add(S&f.one);}
   it=cache.emplace(S,d).first;
 }
 auto &d=it->second;
 if(!d.b.has(S))return;
 c.parity++;
 if(!d.b.has(neg))return;
 c.sign++;
 if(d.inter!=(S|1u))return;
 c.closed++;
 Basis b;U inter=~0u;vector<U> patterns;int zeros=0;
 for(auto f:forms)if((S&~f.dom)==0){
   U o=f.one&S;
   if(rem(pc(o)-2*pc(o&neg)))continue;
   inter&=f.dom;
   if(o){b.add(o);patterns.push_back(o);}
   else zeros++;
 }
 if(inter!=(S|1u)||!b.has(S)||!b.has(neg))return;
 c.moment++;
 // Classification of EVERY survivor: six independent nonzero masks,
 // exactly one compatible form per mask, and only the zero form for zero.
 assert(p==5 && patterns.size()==6 && zeros==1);
 Basis indep;U sum=0;
 for(U a:patterns){assert(indep.add(a));sum^=a;}
 assert(sum==neg);
 int found=0;
 for(U m=0;m<64;m++){
   U s=0;for(int i=0;i<6;i++)if(m>>i&1)s^=patterns[i];
   if(s==S){found++;assert(pc(m)>=3);}
 }
 assert(found==1);
}
bool duf(U s){
 for(int a=1;a<16;a++)if(s>>a&1)
  for(int b=a+1;b<16;b++)if((s>>b&1)&&!(a&b)&&(s>>(a|b)&1))return false;
 return true;
}
bool cross(U s,int b){
 for(int x=0;x<16;x++)if(!(x&b)&&(s>>x&1)&&(s>>(x|b)&1))return false;
 return true;
}
int key(const array<int,4>& v,bool exact){
 int a=0;
 for(int x:v){assert(x>=-8&&x<=8);a=exact?a*17+x+8:a*p+rem(x);}
 return a;
}
Counts run(bool exact,int target=0){
 Counts c;
 int size=exact?17*17*17*17:p*p*p*p;
 vector<vector<Outside>> outs(size);
 array<int,4> mom{};
 U bits[4]{};
 for(int j=0;j<4;j++)for(int x=0;x<16;x++)if(x>>j&1)bits[j]|=1u<<x;
 // Outside nonempty: its signed total is -1 mod p, or prescribed W.
 for(U s=2;s<65536;s+=2){
   if(!duf(s))continue;
   int n=pc(s);
   for(U neg=s;;neg=(neg-1)&s){
     int w=n-2*pc(neg);
     if(exact?w==target:rem(w+1)==0){
       for(int j=0;j<4;j++)mom[j]=pc(s&bits[j])-2*pc(neg&bits[j]);
       outs[key(mom,exact)].push_back({s,neg});c.outside++;
     }
     if(!neg)break;
   }
 }
 // Coordinate 4 is distinguished by a nonzero moment, or by occurrence.
 for(U s=1;s<65536;s++){
   int n=pc(s);
   if(exact?(n%2!=0):n<p)continue;
   U allowed=0;
   for(int b=1;b<16;b++)if(cross(s,b))allowed|=1u<<b;
   if(!allowed)continue;
   for(U neg=s;;neg=(neg-1)&s){
     int w=n-2*pc(neg);
     if(exact?w==0:(w!=0&&rem(w)==0)){
       for(int j=0;j<4;j++)mom[j]=2*pc(neg&bits[j])-pc(s&bits[j]);
       c.inside++;
       for(auto o:outs[key(mom,exact)])if((o.support&~allowed)==0){
         c.join++;
         U S=(s<<16)|o.support,N=(neg<<16)|o.neg;
         if(p<=7)filter(S,N,c);
       }
     }
     if(!neg)break;
   }
 }
 cout<<p<<" "<<(exact?"zero":"nonzero")<<" "<<target<<" "
     <<c.outside<<" "<<c.inside<<" "<<c.join<<" "<<c.parity<<" "
     <<c.sign<<" "<<c.closed<<" "<<c.moment<<"\n";
 return c;
}
int main(){
 cout<<"p branch target outside inside joined parity sign closure moment\n";
 for(int prime:{5,7,11,13}){
   p=prime;if(p<=7)make_forms();
   auto c=run(false);
   if(p==5){
     assert(c.join==699742&&c.moment==44);
     auto a=run(true,4),b=run(true,-6);
     assert(a.moment==1&&b.join==0);
   }
   if(p==7){
     assert(c.join==9500&&c.moment==0);
     auto a=run(true,6),b=run(true,-8);
     assert(a.join==0&&b.join==0);
   }
   if(p>=11)assert(c.join==0);
 }
 cout<<"PASS\n";
}
