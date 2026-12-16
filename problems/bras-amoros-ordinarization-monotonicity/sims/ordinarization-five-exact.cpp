#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=__uint128_t;
using I=int64_t;
using A5=std::array<int,5>;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
U bit(int x){assert(x>=0&&x<128);return U(1)<<x;}
U interval(int lo,int hi){return lo>hi?0:bit(hi+1)-bit(lo);}
I C(int n,int k){if(n<k||k<0||n<0)return 0;I r=1;for(int j=1;j<=k;j++)r=r*(n-j+1)/j;return r;}
U forb(int g,const A5&a){U f=0;for(int i=0;i<5;i++)for(int j=i;j<5;j++){int z=a[i]+a[j]-g;if(z>=1&&z<g)f|=bit(z);}return f;}
bool closed(int g,const A5&a){for(int i=0;i<5;i++)for(int j=i;j<5;j++)if(a[i]+a[j]<=g&&!std::binary_search(a.begin(),a.end(),a[i]+a[j]))return false;return true;}
I generic(int g,const A5&a){
 assert(2*a[0]>g);
 U f=forb(g,a);int M=a[0]-pc(f&interval(1,a[0]));
 U E[4];int n[4];U invalid=f;
 for(int j=0;j<4;j++){invalid|=f<<a[j];E[j]=interval(a[j]+1,std::min(a[j+1],g-1))&~invalid;n[j]=pc(E[j]);}
 I n12=pc(E[0]&(E[1]>>(a[1]-a[0])));
 I n13=pc(E[0]&(E[2]>>(a[1]-a[0])))+pc(E[0]&(E[2]>>(a[2]-a[0])));
 I n22=pc(E[1]&(E[1]>>(a[1]-a[0])));
 I n23=(a[1]-a[0]==a[2]-a[1])?pc(E[1]&(E[2]>>(a[1]-a[0]))):0;
 return C(M,5)+n[0]*C(M-1,3)+n[1]*C(M-2,2)+n[2]*C(M-3,1)+n[3]+C(n[0],2)*C(M-2,1)+I(n[0])*n[1]+n12*(M-3)+n13+n22+n23;
}
I general(int g,const A5&a){
 U f=forb(g,a);std::array<U,128> p{};U mins=0,uppers=0;std::vector<U> upper;
 for(int z=1;z<g;z++){
  if(f&bit(z))continue;
  U m=bit(z);bool ok=true;
  for(int x:a){if(x>=z)break;if(!p[z-x]){ok=false;break;}m|=p[z-x];}
  if(!ok||pc(m)>5)continue;
  p[z]=m;if(z<=a[0])mins|=bit(z);else{uppers|=bit(z);upper.push_back(m);}
 }
 int M=pc(mins);I ans=C(M,5);
 auto dfs=[&](auto&&self,int start,U u,int k)->void{
  for(int i=start;i<(int)upper.size();i++){
   U v=u|upper[i];int sz=pc(v);if(sz>5)continue;int ku=pc(v&uppers);
   if(ku!=k+1)continue;
   int l=sz-ku;ans+=C(M-l,5-sz);
   if(k+1<4&&sz<5)self(self,i+1,v,k+1);
  }
 };
 dfs(dfs,0,0,0);return ans;
}
I literal(int g,const A5&a){I cnt=0;U base=interval(1,g);for(int x:a)base&=~bit(x);for(int i=1;i<g;i++)for(int j=i+1;j<g;j++)for(int k=j+1;k<g;k++)for(int l=k+1;l<g;l++)for(int m=l+1;m<g;m++){
 U gaps=base|bit(g+i)|bit(g+j)|bit(g+k)|bit(g+l)|bit(g+m);bool ok=true;
 for(int x=1;x<2*g&&ok;x++)if(!(gaps&bit(x)))for(int y=x;x+y<2*g;y++)if(!(gaps&bit(y))&&(gaps&bit(x+y))){ok=false;break;}
 cnt+=ok;
 }return cnt;}
std::pair<I,I> formulaTR(int g,int a){I n,bad;
 if(3*a>g){int k=g-a-g/2;n=C(a-1,3)+k*(a-2)+(g/2-a);bad=3*a==g+1?n:C(a-2,2)+k+(g%2)*(a-3);}
 else if(4*a>g){n=C(a-1,2)+g-a-g/2-1+(a%2==0&&7*a>2*g);bad=4*a==g+1?n:a-2+g%2+(a%2==0&&7*a==2*g+2);}
 else if(5*a>g){n=a-1;bad=5*a==g+1?n:1;}
 else {n=1;bad=6*a==g+1;}
 return {n,bad};
}
int main(int argc,char**argv){int maxg=argc>1?atoi(argv[1]):99;assert(maxg<=99);int ming=argc>2?atoi(argv[2]):1;I prev=argc>3?atoll(argv[3]):0;int last=0;
 for(int g=ming;g<=maxg;g++){
  I total=0,nA=0;
  auto emit=[&](A5 a){assert(closed(g,a));I n=2*a[0]>g?generic(g,a):general(g,a);if(2*a[0]>g&&g<=30)assert(n==general(g,a));if(g<=16)assert(n==literal(g,a));++nA;total+=n;};
  for(int a=g/2+1;a<=g;a++)for(int b=a+1;b<=g;b++)for(int c=b+1;c<=g;c++)for(int d=c+1;d<=g;d++)for(int e=d+1;e<=g;e++)emit({a,b,c,d,e});
  for(int a=g/6+1;a<=g/2;a++){
   I T=0,R=0;
   auto en=[&](A5 A){std::sort(A.begin(),A.end());assert(std::adjacent_find(A.begin(),A.end())==A.end());assert(A[0]==a);++T;bool bad=false;for(int x:A)for(int y:A)bad|=x+y==g+1;R+=bad;emit(A);};
   std::vector<int> high;for(int x=g-a+1;x<=g;x++)if(x%a)high.push_back(x);
   if(3*a>g){
    for(int i=0;i<(int)high.size();i++)for(int j=i+1;j<(int)high.size();j++)for(int k=j+1;k<(int)high.size();k++)en({a,2*a,high[i],high[j],high[k]});
    for(int t=a+1;t<=g-a;t++){
     if(2*t<=g)en({a,2*a,t,t+a,2*t});
     else for(int u:high)if(u!=t+a)en({a,2*a,t,t+a,u});
    }
   }else if(4*a>g){
    for(int i=0;i<(int)high.size();i++)for(int j=i+1;j<(int)high.size();j++)en({a,2*a,3*a,high[i],high[j]});
    for(int t=g/2+1;t<=g-a;t++)if(t!=2*a)en({a,2*a,3*a,t,t+a});
    if(a%2==0&&7*a>2*g)en({a,2*a,3*a,3*a/2,5*a/2});
   }else if(5*a>g){for(int t:high)en({a,2*a,3*a,4*a,t});}
   else en({a,2*a,3*a,4*a,5*a});
   if(g>=51){auto [t,r]=formulaTR(g,a);if(T!=t||R!=r){std::cerr<<"TR error "<<g<<" "<<a<<" "<<T<<" "<<R<<" "<<t<<" "<<r<<"\n";return 1;}}
   if(g<=35){I t=0,r=0;for(int b=a+1;b<=g;b++)for(int c=b+1;c<=g;c++)for(int d=c+1;d<=g;d++)for(int e=d+1;e<=g;e++){A5 A{a,b,c,d,e};if(closed(g,A)){t++;bool bad=false;for(int x:A)for(int y:A)bad|=x+y==g+1;r+=bad;}}assert(T==t&&R==r);}
  }
  assert(total>=prev);if(g>=2)assert((total==prev)==(g<=9||g==11||g==13));
  std::cout<<g<<" "<<nA<<" "<<total<<" "<<total-prev<<std::endl;if(total==prev)last=g;prev=total;
 }
 std::cout<<"last equal upper genus "<<last<<"\n";
}
