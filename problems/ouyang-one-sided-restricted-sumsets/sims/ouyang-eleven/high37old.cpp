#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;using U=uint64_t;constexpr int p=37,n=11;constexpr U field=(1ull<<p)-1;
U rot(U x,int d){return d?((x<<d)|(x>>(p-d)))&field:x;}
int pop(U x){return __builtin_popcountll(x);}int mod(int x){x%=p;return x<0?x+p:x;}
int inv[p],a[p+1];long long tested,corrok,orbits,acases;int m,c,s,maxbad;U C,good;
bool canonical(U X){vector<int> b;for(U z=X;z;z&=z-1)b.push_back(__builtin_ctzll(z));for(int k=2;k<p;k++){U Z=0;for(int x:b)Z|=1ull<<mod(k*x);for(int j=0;j<p;j++){if(Z<X)return false;Z=rot(Z,1);}}return true;}
void testA(U A){acases++;int cnt=0;for(U z=good;z;z&=z-1){int b=__builtin_ctzll(z);if(pop(rot(A,b)&C)<=1)cnt++;if(cnt+pop(z)-1<n)return;}if(cnt>=n){cerr<<"COUNTEREXAMPLE m="<<m<<" A="<<A<<" C="<<C<<" low="<<cnt<<endl;abort();}}
void extend(U avail,int k,U A){if(!k){testA(A);return;}while(pop(avail)>=k){U bit=avail&-avail;avail^=bit;extend(avail,k-1,A|bit);}}
void testC(U X){tested++;U bad=0;for(int d=1;d<=p/2;d++)if(pop(X&rot(X,d))<s-9){bad|=(1ull<<d)|(1ull<<(p-d));if(pop(bad)>2*maxbad)return;}corrok++;if(!canonical(X))return;orbits++;C=(c==s?X:field^X);good=field^bad;
 for(int d=1;d<=p/n;d++){if(!(good>>d&1))continue;U C2=rot(C,p-d),base=field^(C|C2),a=C&~C2,b=C2&~C,z=C&C2;if(pop(base)<m-2)continue;
   extend(base,m,0);if(pop(base)>=m-1)for(U w=a|b|z;w;w&=w-1)extend(base,m-1,w&-w);
   for(U u=a;u;u&=u-1)for(U v=b;v;v&=v-1)extend(base,m-2,(u&-u)|(v&-v));
 }
}
void necklace(int t,int per,int ones,U X){if(ones>s||ones+p-t+1<s)return;if(t>p){if(p%per==0&&ones==s)testC(X);return;}int b=a[t-per];a[t]=b;necklace(t+1,per,ones+b,(X<<1)|b);if(!b){a[t]=1;necklace(t+1,t,ones+1,(X<<1)|1);}}
int main(int argc,char**argv){maxbad=atoi(argv[1]);c=atoi(argv[2]);m=p-c-7;s=min(c,p-c);assert(m>=11&&m<=c&&c>=15);a[0]=0;necklace(1,1,0,0);cout<<"c="<<c<<" m="<<m<<" s="<<s<<" tested="<<tested<<" corr="<<corrok<<" orbits="<<orbits<<" A="<<acases<<endl;}
