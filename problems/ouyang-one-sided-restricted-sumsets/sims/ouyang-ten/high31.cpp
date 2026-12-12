#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;constexpr int p=31;constexpr U field=(1u<<31)-1;
U rot(U x,int d){return d?((x<<d)|(x>>(31-d)))&field:x;}
int pop(U x){return __builtin_popcount(x);}
int mod(int x){x%=p;return x<0?x+p:x;}
int inv[31];long long tested,corrok,orbits,acases;int n=10,m,c,maxbad;U C,good;
bool canonical(U X){vector<int> a;for(int x=0;x<p;x++)if(X>>x&1)a.push_back(x);for(int x:a)for(int y:a)if(x!=y){int k=inv[mod(y-x)];U z=0;for(int v:a)z|=1u<<mod((v-x)*k);if(z<X)return false;}return true;}
void testA(U A){acases++;int cnt=0;for(U z=good;z;z&=z-1){int b=__builtin_ctz(z);if(pop(rot(A,b)&C)<=1)cnt++;if(cnt+pop(z)-1<10)return;}if(cnt>=n){cerr<<"COUNTEREXAMPLE m="<<m<<" A="<<A<<" C="<<C<<" low="<<cnt<<endl;abort();}}
void extend(U avail,int k,U A){if(k==0){testA(A);return;}while(pop(avail)>=k){U bit=avail&-avail;avail^=bit;extend(avail,k-1,A|bit);}}
void testC(U X){tested++;U bad=0;for(int d=1;d<=15;d++)if(pop(X&rot(X,d))<c-8){bad|=(1u<<d)|(1u<<(31-d));if(pop(bad)>2*maxbad)return;}corrok++;if(!canonical(X))return;orbits++;C=X;good=field^bad;
 // A may be translated so 0 and d are both low shifts, where 1<=d<=floor(p/n).
 for(int d=1;d<=p/n;d++){if(!(good>>d&1))continue;U C2=rot(C,p-d),base=field^(C|C2),a=C&~C2,b=C2&~C,z=C&C2;
   extend(base,m,0);for(U w=a|b|z;w;w&=w-1)extend(base,m-1,w&-w);
   for(U u=a;u;u&=u-1)for(U v=b;v;v&=v-1)extend(base,m-2,(u&-u)|(v&-v));
 }
}
int main(int argc,char**argv){maxbad=atoi(argv[1]);for(int x=1;x<p;x++)for(int y=1;y<p;y++)if(x*y%p==1)inv[x]=y;
 for(c=14;c<=15;c++){m=p-c-6;tested=corrok=orbits=acases=0;for(U s=(1u<<(c-2))-1;s<(1u<<29);){testC((s<<2)|3);U u=s&-s,v=s+u;s=v+(((v^s)/u)>>2);}cout<<"c="<<c<<" m="<<m<<" tested="<<tested<<" corr="<<corrok<<" orbits="<<orbits<<" A="<<acases<<endl;}}
