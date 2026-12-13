#include <cassert>
#include <cstdio>
#include <vector>
using namespace std;
int mod(int a,int b){int r=a%b;return r<0?r+b:r;}
int largest(int a){int p=1;for(int d=2;d*d<=a;++d)while(a%d==0)p=d,a/=d;return a>1?a:p;}
int main(){long long total=0,zero=0,moment=0,terminal=0;
for(int p=7;p<73;++p){if(largest(p)!=p)continue;
 vector<int> inv(p);for(int a=1;a<p;++a)for(int b=1;b<p;++b)if(a*b%p==1)inv[a]=b;
 long long before=total,beforem=moment;
 for(int r=1;r<=p;++r){int k=6*p+r,L=k/p;
  for(int D=3;D<=k;D+=2){if(largest(D)>=p||(D%3==0&&r%3!=2))continue;
   for(int J=0;J<D;++J){if(D%3==0&&J%3!=1)continue;
    ++total;
    bool witness=false;
    for(int a=1;a<p;++a){int count=0;
      for(int i=a;i<=k;i+=p){int j=mod(J-2*i,D);if(j<=k-i)count+=1+(k-i-j)/D;}
      if(count%p){witness=true;break;}
    }
    if(!witness){++zero;printf("unit survivor %d %d %d %d\n",p,r,D,J);}
    int T=-1;bool bad=false;
    for(int l=0;l<D;++l){int A=0,B=0;
     for(int s=1;s<=L;++s){if(s==p)continue;int z=mod(J-l*s*p,D),n=(z<=k-s*p)?1+(k-s*p-z)/D:0;
       A=mod(A+n*inv[s],p); B=mod(B+(long long)inv[s]*(n*z+D*n*(n-1)/2)%p,p);}
     if(A){int t=B*inv[A]%p;if(T>=0&&T!=t){bad=true;break;}T=t;}else if(B){bad=true;break;}
    }
    if(bad)continue;
    ++moment;
    for(int t=0;t<p;++t){if(T>=0&&T!=t)continue;bool ok=true;
      for(int l=0;l<D&&ok;++l){vector<int> counts(p,0);
       for(int s=1;s<=L;++s){if(s==p)continue;int z=mod(J-l*s*p,D);for(int j=z;j<=k-s*p;j+=D)++counts[mod(t-j,p)*inv[s]%p];}
       for(int y=2;y<p;++y)if(counts[y]!=counts[1]){ok=false;break;}
      }
      if(ok){++terminal;printf("singular survivor %d %d %d %d %d\n",p,r,D,J,t);}
    }
   }
  }
 }
 printf("p=%d profiles=%lld moments=%lld\n",p,total-before,moment-beforem);fflush(stdout);
}
printf("total=%lld unit_survivors=%lld moment_profiles=%lld terminal=%lld\n",total,zero,moment,terminal);
assert(zero==0&&terminal==0);
}
