#include <array>
#include <cstdio>
#include <vector>
using A=std::array<int,11>;
int mod(int x){x%=41; return x<0?x+41:x;}
int inv(int x){for(int y=1;y<41;y++) if(x*y%41==1)return y;return 0;}
A pair_poly(int r,int s,int a,int b,bool neg){A p{};p[0]++;int c=neg?-1:1;p[r]+=c*a;p[s]+=c*b;p[(r+s)%11]+=a*b;for(int &x:p)x=mod(x);return p;}
A mul(const A& a,const A&b){A out{};for(int i=0;i<11;i++)if(a[i])for(int j=0;j<11;j++)if(b[j])out[(i+j)%11]+=a[i]*b[j];for(int &x:out)x=mod(x);return out;}
int main(){std::vector<int> b;for(int x=1;x<41;x++)if(x*x%41) {int y=1;for(int j=0;j<20;j++)y=y*x%41;if(y==1)b.push_back(x);}if(b.size()!=20)return 2;
long long cases=0,constant=0,other=0;std::array<long long,41> hist{};
for(int s=1;s<=5;s++)for(int t=s;t<=5;t++)for(int u=t;u<=5;u++){std::vector<A> p,q,r,w;for(int x:b)for(int y:b){p.push_back(pair_poly(1,s,x,y,false));q.push_back(pair_poly(1,s,x,y,true));r.push_back(pair_poly(t,u,x,y,false));w.push_back(pair_poly(t,u,x,y,true));}for(int i=0;i<400;i++)for(int j=0;j<400;j++){cases++;A N=mul(p[i],r[j]),D=mul(q[i],w[j]);int k=0;while(k<10&&D[k]==D[10])k++;if(k==10){printf("zero denom\n");return 1;}int c=mod((N[k]-N[10])*inv(mod(D[k]-D[10])));bool ok=true;for(int h=0;h<10;h++)if(mod(N[h]-N[10]-c*(D[h]-D[10]))){ok=false;break;}if(ok){constant++;hist[c]++;if(c!=1&&c!=40){other++;if(other<=20)printf("other r=(1,%d,%d,%d) b=(%d,%d,%d,%d) C=%d\n",s,t,u,b[i/20],b[i%20],b[j/20],b[j%20],c);}}}}
printf("cases=%lld constant=%lld other=%lld\n",cases,constant,other);for(int c=0;c<41;c++)if(hist[c])printf("C=%d count=%lld\n",c,hist[c]);
return !(cases==5600000 && constant==2740 && other==0);}
