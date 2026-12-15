#include <bits/stdc++.h>
using namespace std;
using int64=long long;
int main(int argc, char** argv){
 int LO=10001, HI=20000;
 if(argc==3){LO=atoi(argv[1]);HI=atoi(argv[2]);}
 int qcap=1; while((int64)(qcap+1)*(qcap+1)*(qcap+1)*1000000LL<27270901LL*HI)qcap++;
 int mx=2*HI+4*qcap+100;
 vector<int> spf(mx+1); for(int i=0;i<=mx;i++) spf[i]=i;
 for(int i=2;i*i<=mx;i++) if(spf[i]==i) for(int j=i*i;j<=mx;j+=i) if(spf[j]==j) spf[j]=i;
 auto isprime=[&](int n){return n>=2&&spf[n]==n;};
 auto factor=[&](int n){vector<pair<int,int>> v;while(n>1){int p=spf[n],e=0;while(n%p==0)n/=p,e++;v.push_back({p,e});}return v;};
 int64 tested=0; vector<tuple<int,int,int,int,int,int,int>> found;
 for(int p=LO;p<=HI;p++){
  if(isprime(p)) continue;
  int qmax=1;while((int64)(qmax+1)*(qmax+1)*(qmax+1)*1000000LL<27270901LL*p)qmax++;
  for(int q=1;q<=qmax&&q<p;q++){
   if(gcd(p,q)!=1||isprime(p+q))continue;
   tested++;
   int L=2*p+q, xs[3]={L,2*(p-q),2*p+4*q};
   map<int,int> ex;
   for(int x:xs)for(auto [pr,e]:factor(x))ex[pr]+=e;
   vector<int64> divs={1};
   for(auto [pr,e]:ex){vector<int64> old=divs;int64 pow=1;for(int j=1;j<=e;j++){pow*=pr;for(auto d:old)divs.push_back(d*pow);}}
   for(auto dd:divs)for(int sg:{1,-1}){
    int64 D=sg*dd;
    if((D+L)%q)continue;
    int64 k=(D+L)/q;
    if(k<=0||q*k<=L)continue;
    __int128 num=(__int128)q*q*q*k*(k*k-9);
    __int128 den=(__int128)27*p*(p+q)*D;
    if(den==0||num%den)continue;
    int64 H=(int64)(num/den);
    if(H<3||((__int128)3*H*p)%q)continue;
    int64 T=3*H*p/q;
    __int128 dn=(__int128)36*(3*(__int128)H*p*(p+q)+(__int128)q*q)-(__int128)3*k*k*q*q;
    __int128 dq=(__int128)q*q;
    if(dn<0||dn%dq)continue;
    int64 delta=(int64)(dn/dq);
    int64 s=sqrtl((long double)delta);while((__int128)(s+1)*(s+1)<=delta)s++;while((__int128)s*s>delta)s--;
    if(s*s!=delta||(k+s)%2)continue;
    int64 y1=-k,y2=(k-s)/2,y3=(k+s)/2;
    if(!(y2<y1&&y1<y3))continue;
    if((y1+T)%3||(y2+T)%3||(y3+T)%3)continue;
    int64 a=(y1+T)/3+1,b=(y2+T)/3+1,c=(y3+T)/3+1;
    if(a<=0||b<=0||c<=0||a==b||a==c||b==c)continue;
    __int128 u=a+b+c-3;
    __int128 v=(__int128)a*b+(__int128)a*c+(__int128)b*c-a-b-c+1;
    __int128 w=(__int128)a*b*c;
    if(q*u != 3*(__int128)H*p)continue;
    if((__int128)q*q*v != 3*(__int128)H*(H-1)*p*p)continue;
    if((__int128)q*q*q*w != (__int128)H*(H-1)*(H-2)*p*p*p)continue;
    found.emplace_back(p,q,H,k,a,b,c);
   }
  }
 }
 cout<<"range "<<LO<<".."<<HI<<" tested composite pairs "<<tested<<" solutions "<<found.size()<<"\n";
 for(auto x:found)cout<<get<0>(x)<<","<<get<1>(x)<<" H="<<get<2>(x)<<" k="<<get<3>(x)<<" a="<<get<4>(x)<<" b="<<get<5>(x)<<" c="<<get<6>(x)<<"\n";
 if(LO==10001 && HI==100000 && (tested!=4326330 || !found.empty())) return 1;
}
