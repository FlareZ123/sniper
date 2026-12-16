#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=__uint128_t;
using I=int64_t;
using A6=std::array<int,6>;
I bin[130][7];
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
U bit(int x){assert(x>=0&&x<128);return U(1)<<x;}
U interval(int lo,int hi){return lo>hi?0:bit(hi+1)-bit(lo);}
U shr(U u,int h){return h>=128?0:u>>h;}
I C(int n,int k){return n<k||k<0||n<0?0:bin[n][k];}
U forb(int g,const A6&a){U f=0;for(int i=0;i<6;i++)for(int j=i;j<6;j++){int z=a[i]+a[j]-g;if(z>=1&&z<g)f|=bit(z);}return f;}
bool closed(int g,const A6&a){for(int i=0;i<6;i++)for(int j=i;j<6;j++)if(a[i]+a[j]<=g&&!std::binary_search(a.begin(),a.end(),a[i]+a[j]))return false;return true;}
I shallow(int g,const A6&a,U f,int M){
 U E[5];int n[5];U invalid=f;int cap=std::min(g-1,2*a[0]);
 for(int j=0;j<5;j++){invalid|=f<<a[j];E[j]=interval(a[j]+1,std::min(a[j+1],cap))&~invalid;n[j]=pc(E[j]);}
 const int h=a[1]-a[0], k=a[2]-a[0], l=a[3]-a[0];
 I n12=pc(E[0]&(E[1]>>h));
 I n13=pc(E[0]&(E[2]>>h))+pc(E[0]&(E[2]>>k));
 I n14=pc(E[0]&(E[3]>>h))+pc(E[0]&(E[3]>>k))+pc(E[0]&(E[3]>>l));
 I n22=pc(E[1]&(E[1]>>h));
 I p23=pc(E[1]&(E[2]>>h));I n23=p23+pc(E[1]&(E[2]>>k))+(k==2*h?0:pc(E[1]&(E[2]>>(k-h))));
 I n23b=k==2*h?p23:0;
 I n24=(k==2*h||l==2*h?pc(E[1]&(E[3]>>h)):0)+(l==k+h?pc(E[1]&(E[3]>>k)):0);
 I n33=k==2*h?pc(E[2]&(E[2]>>h)):0;
 I n34=k==2*h&&l==3*h?pc(E[2]&(E[3]>>h)):0;
 I n122=pc(E[0]&(E[1]>>h)&shr(E[1],2*h));
 I n113=pc(E[2]&(E[0]<<h)&(E[0]<<k));
 I n123=k==2*h?pc(E[0]&(E[1]>>h)&(E[2]>>k)):0;
 return C(M,6)+n[0]*C(M-1,4)+n[1]*C(M-2,3)+n[2]*C(M-3,2)+n[3]*C(M-4,1)+n[4]
 +C(n[0],2)*C(M-2,2)+I(n[0])*n[1]*C(M-3,1)+n12*C(M-3,2)
 +I(n[0])*n[2]+n13*(M-4)+n14+C(n[1],2)+n22*(M-4)+n23+n23b*(M-4)+n24+n33+n34
 +C(n[0],3)+n12*(n[0]-1)+n122+n113+n123;
}
I fast(int g,const A6&a){
 U f=forb(g,a);int m=a[0];int M=m-pc(f&interval(1,m));I ans=shallow(g,a,f,M);if(2*m>=g-1)return ans;
 std::array<U,128> p{};std::vector<int> up,deep;U mins=interval(1,m)&~f,upperDomain=interval(m+1,g-1);
 for(int z=1;z<g;z++){
  if(f&bit(z))continue;
  U u=bit(z);bool ok=true;
  for(int x:a){if(x>=z)break;if(!p[z-x]){ok=false;break;}u|=p[z-x];}
  if(!ok||pc(u)>6)continue;
  p[z]=u;if(z>m){up.push_back(z);if(z>2*m)deep.push_back(z);}
 }
 auto finish=[&](U u,U selected){int s=pc(u);if(s>6)return I(0);U ends=(u&upperDomain)&~(u>>m);if(ends!=selected)return I(0);return C(M-pc(u&mins),6-s);};
 for(int z:deep){ans+=finish(p[z],bit(z));for(int w:up){if(w==z||w%m==z%m||(w>2*m&&w>z))continue;ans+=finish(p[z]|p[w],bit(z)|bit(w));}}
 return ans;
}
I general(int g,const A6&a){U f=forb(g,a);std::array<U,128> p{};U mins=0,uppers=0;std::vector<U> up;
 for(int z=1;z<g;z++){if(f&bit(z))continue;U u=bit(z);bool ok=true;for(int x:a){if(x>=z)break;if(!p[z-x]){ok=false;break;}u|=p[z-x];}if(!ok||pc(u)>6)continue;p[z]=u;if(z<=a[0])mins|=bit(z);else{uppers|=bit(z);up.push_back(u);}}
 int M=pc(mins);I ans=C(M,6);
 auto dfs=[&](auto&&self,int start,U u,int k)->void{for(int i=start;i<(int)up.size();i++){U v=u|up[i];int sz=pc(v);if(sz>6||pc(v&uppers)!=k+1)continue;ans+=C(M-pc(v&mins),6-sz);if(k+1<5&&sz<6)self(self,i+1,v,k+1);}};dfs(dfs,0,0,0);return ans;
}
I literal(int g,const A6&a){I cnt=0;U base=interval(1,g);for(int x:a)base&=~bit(x);
 auto rec=[&](auto&&self,int next,int rem,U gaps)->void{if(!rem){for(int x=1;x<2*g;x++)if(!(gaps&bit(x)))for(int y=x;x+y<2*g;y++)if(!(gaps&bit(y))&&(gaps&bit(x+y)))return;cnt++;return;}for(int z=next;z<=g-rem;z++)self(self,z+1,rem-1,gaps|bit(g+z));};
 rec(rec,1,6,base);return cnt;
}
int main(int argc,char**argv){for(int n=0;n<130;n++){bin[n][0]=1;for(int k=1;k<=6;k++)bin[n][k]=n<k?0:(n==k?1:bin[n-1][k-1]+bin[n-1][k]);}int maxg=argc>1?atoi(argv[1]):101;assert(maxg<=101);int ming=argc>2?atoi(argv[2]):1;I prev=argc>3?atoll(argv[3]):0;int last=0;
 for(int g=ming;g<=maxg;g++){I total=0,nA=0;
  auto emit=[&](const A6&A){I n=fast(g,A);if(g<=32)assert(n==general(g,A));if(g<=17)assert(n==literal(g,A));++nA;total+=n;};
  for(int a=g/2+1;a<=g;a++)for(int b=a+1;b<=g;b++)for(int c=b+1;c<=g;c++)for(int d=c+1;d<=g;d++)for(int e=d+1;e<=g;e++)for(int f=e+1;f<=g;f++)emit({a,b,c,d,e,f});
  for(int a=g/7+1;a<=g/2;a++){
   int t=g/a,n=6-t;A6 A{};for(int j=0;j<t;j++)A[j]=(j+1)*a;
   I T=0,R=0;auto en=[&](){A6 B=A;std::sort(B.begin(),B.end());if(!closed(g,B))return;assert(B[0]==a&&std::adjacent_find(B.begin(),B.end())==B.end());T++;bool bad=false;for(int x:B)for(int y:B)bad|=x+y==g+1;R+=bad;emit(B);};
   auto rec=[&](auto&&self,int next,int rem)->void{if(!rem){en();return;}for(int z=next;z<=g;z++){if(z%a==0)continue;int len=std::min(rem,(z-a-1)/a+1);for(int l=1;l<=len;l++){A[6-rem+l-1]=z-(l-1)*a;self(self,z+1,rem-l);}}};
   rec(rec,g-a+1,n);
   if(a>=2)assert(T<=C(a+n-2,n));
   if(a>=2&&(g+1)%a!=0)assert(2*R<=6*C(a+n-3,n-1)+(a-1)*C(a+n-4,n-2));
   if(g<=32){I t2=0,r2=0;for(int b=a+1;b<=g;b++)for(int c=b+1;c<=g;c++)for(int d=c+1;d<=g;d++)for(int e=d+1;e<=g;e++)for(int f=e+1;f<=g;f++){A6 B{a,b,c,d,e,f};if(closed(g,B)){t2++;bool bad=false;for(int x:B)for(int y:B)bad|=x+y==g+1;r2+=bad;}}assert(T==t2&&R==r2);}
  }
  if(total<prev){std::cerr<<"DECREASE "<<g<<" "<<prev<<" "<<total<<"\n";return 1;}
  if(g>=2)assert((total==prev)==(g<=11||g==13||g==15));
  std::cout<<g<<" "<<nA<<" "<<total<<" "<<total-prev<<std::endl;if(total==prev)last=g;prev=total;
 }std::cout<<"last equal upper genus "<<last<<"\n";
}
