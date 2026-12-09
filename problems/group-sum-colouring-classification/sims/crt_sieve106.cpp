// Exact all-size CRT sieve. No floating-point arithmetic.
#include <bits/stdc++.h>
using namespace std; using I=int64_t; using L=__int128_t;
I pw(I x,I n,I m){x=(x%m+m)%m;I y=1;while(n){if(n&1)y=L(y)*x%m;x=L(x)*x%m;n/=2;}return y;}
I power(I x,int a){I y=1;while(a--)y*=x;return y;}
bool prime(int x){if(x<2)return false;for(int d=2;d<=x/d;++d)if(x%d==0)return false;return true;}
I inv(I a,I m){I b=m,x=1,y=0;while(b){I q=a/b,t=a%b;a=b;b=t;t=x-q*y;x=y;y=t;}assert(a==1);return (x%m+m)%m;}
I constant(I s,int j,int p,int a){I m=power(p,a);int U=p*a;vector<I>d(U+1);for(int i=0;i<=U;i++)d[i]=pw(i,s,m);I ans=0;for(int u=1;u<=U;u++){for(int i=0;i<=U-u;i++)d[i]=(d[i+1]-d[i]+m)%m;if(u%p){I z=L(d[0])*inv(u,m)%m*pw(-u,s+j,m)%m;ans=(ans+(u&1?z:m-z))%m;}}return ans;}
vector<I> prime_roots(int p){I m=I(p)*p;int N=2*p-1;vector<I>S(N+1),f(N+1,1),v(N+1,1),c(N+1);S[0]=1;for(int i=1;i<=N;i++){f[i]=f[i-1]*i%m;v[i]=pw(-i,p,m);}for(int n=1;n<=N;n++){for(int i=1;i<=N;i++)v[i]=v[i]*(m-i)%m;for(int u=n;u>=1;u--)S[u]=(S[u-1]+u*S[u])%m;S[0]=0;I z=0;for(int u=1;u<=n;u++){I b=f[u-1]*S[u]%m*v[u]%m;z=(z+(u&1?b:m-b))%m;}c[n]=z;}
 vector<I> roots;assert(c[1]!=0);for(int s=2;s<=p;s++)if(c[s]%p==0){I d=(c[s+p-1]-c[s]+m)%m;assert(d%p==0);if(d==0){if(c[s]==0)for(int k=0;k<p;k++)roots.push_back((s+I(k)*(p-1))%(I(p)*(p-1)));}else{I k=(p-c[s]/p)%p*inv(d/p,p)%p;roots.push_back((s+k*(p-1))%(I(p)*(p-1)));}}
 sort(roots.begin(),roots.end());return roots;}
vector<I> roots(int j,int p,int k){if(k==1)return prime_roots(p);int a=2*k;I M=(p-1)*power(p,a-1);vector<I>v;for(int s=1;s<a;s++)assert(constant(s,j,p,a)!=0);
 for(int s=a;s<a+p-1;s++)if(!constant(s,j,p,1))v.push_back(s);
 I m=p-1;for(int b=2;b<=a;b++){vector<I>w;for(I s:v)for(int u=0;u<p;u++)if(!constant(s+u*m,j,p,b))w.push_back(s+u*m);v.swap(w);m*=p;}for(I&s:v)s%=M;sort(v.begin(),v.end());return v;}
struct Row {int j,l,N;vector<vector<int>> B;vector<int> fact,ifact,invv;Row(int j_,int l_,int N_):j(j_),l(l_),N(N_),B(N+1,vector<int>(N/j+1)),fact(N+1,1),ifact(N+1,1),invv(N+1){assert(N<l&&(l-1)%j==0);for(int n=1;n<=N;n++)fact[n]=I(fact[n-1])*n%l;ifact[N]=pw(fact[N],l-2,l);for(int n=N;n>=1;n--)ifact[n-1]=I(ifact[n])*n%l;for(int n=1;n<=N;n++)invv[n]=I(fact[n-1])*ifact[n]%l;
 vector<vector<int>> P(N+1,vector<int>(N+1));for(int b=1;b<=N;b++){if(b==1)for(int u=1;u<=N;u++)P[b][u]=l-u;else for(int u=1;u<=N;u++)P[b][u]=I(P[b-1][u])*(l-u)%l;}
 vector<int>S(N+1),C(N+1);S[0]=1;
 for(int a=1;a<=N;a++){for(int u=a;u>=1;u--)S[u]=(S[u-1]+I(u)*S[u])%l;S[0]=0;for(int u=1;u<=a;u++)C[u]=I(fact[u-1])*S[u]%l*(u&1?1:l-1)%l;
 for(int b=(a-1)%j+1;b<=N;b+=j){I z=0;for(int u=1;u<=a;u++)z+=I(C[u])*P[b][u];B[a][(b-1)/j]=z%l*ifact[a]%l*ifact[b]%l*a%l;}}
 }
 vector<int> eval(int h, const vector<int>&exps)const{vector<int>out;h%=l;if(h==0){for(int s:exps){int t=(s+j-1)%(l-1)+1;out.push_back(B[s][(t-1)/j]!=0);}return out;}vector<vector<int>> Q(N+1,vector<int>(N/j+1));vector<int>res(N+1);for(int u=1;u<=N;u++)res[u]=(u-1)%j+1;for(int a=1;a<=N;a++){int ra=res[a];for(int kb=0,b=ra;b<=N;kb++,b+=j){I z=B[a][kb];for(int u=1;u<a;u++){int K=kb-(res[u]>=ra);if(K<0)continue;const int* x=B[u].data();const int* y=Q[a-u].data()+K;I sum=0;for(int v=0;v<=K;v++)sum+=I(x[v])*y[-v];z+=sum;}Q[a][kb]=z%l*h%l*invv[a]%l;}}
 for(int s:exps){int t=(s+j-1)%(l-1)+1;out.push_back(Q[s][(t-1)/j]!=0);}return out;}
};
struct Prog{I r,m;};
optional<Prog> intersect(Prog a,int b,int Lp){I d=gcd(a.m,I(Lp));if((b-a.r)%d)return nullopt;I v=Lp/d,k=v==1?0:((b-a.r)/d%v+v)%v*inv(a.m/d%v,v)%v;L m=L(a.m)*v,r=L(a.r)+L(a.m)*k;r=(r-1)%m+1;assert(m<=numeric_limits<I>::max());return Prog{I(r),I(m)};}
struct Case{int h;vector<Prog>ps;};
void audit(){
 assert(prime_roots(5)==vector<I>{19});assert(roots(25,5,2)==vector<I>{39});
 Row r5(5,31,14),r25(25,251,64);
 for(int h=0;h<31;h++)assert(r5.eval(h,{9})[0]);
 for(int h=0;h<251;h++)assert(r25.eval(h,{39})[0]);
 int count=0;for(int m=1;m<=12;m++)for(int l=1;l<=12;l++)for(int r=1;r<=m;r++)for(int b=1;b<=l;b++){
  const I bound=43;auto p=intersect({r,m},b,l);for(int x=1;x<=bound;x++){
   bool a=(x-r)%m==0&&(x-b)%l==0, c=p&&x>=p->r&&(x-p->r)%p->m==0;assert(a==c);++count;}}
 cout<<"rootless j=5,25 and "<<count<<" CRT membership checks PASS\n";
}
int main(int argc,char**argv){audit();int H=argc>1?atoi(argv[1]):100000,lo=argc>2?atoi(argv[2]):5,hi=argc>3?atoi(argv[3]):0,maxmul=argc>4?atoi(argv[4]):24;assert(H>=1&&H<=1000000&&maxmul>=2&&maxmul<=100);if(hi==0)while(hi+1<=H/(hi+1))++hi;
 I initial=0,remaining=0;for(int p=lo+(lo%2==0);p<=hi;p+=2)if(prime(p))for(int j=p,k=1;j<=H/j;j*=p,++k){if(j==5||j==25)continue;I M=(p-1)*power(p,2*k-1);auto rs=roots(j,p,k);if(j==7){assert(rs==vector<I>({14,28,41}));rs={41};}if(p<=43&&k==1){vector<I>r0;for(int s=2;s<2+M;s++)if(!constant(s,j,p,2))r0.push_back(s%M);sort(r0.begin(),r0.end());if(j==7)r0={41};assert(rs==r0);}
 vector<Case> cs;for(int h=j*j;h<=H;h+=2*j*j){if(h%3==0)continue;Case c{h,{}};for(I r:rs)c.ps.push_back({r?r:M,M});if(!c.ps.empty())cs.push_back(c);}
 I n=0;for(auto&c:cs)n+=c.ps.size();initial+=n;cout<<"j="<<j<<" roots="<<rs.size()<<" initial="<<n<<flush;
 for(int mul=2;mul<=maxmul;mul+=2){if(cs.empty())break;int l=mul*j+1;if(!prime(l))continue;
 map<int,set<int>> want;for(auto&c:cs)for(auto a:c.ps){int d=gcd(a.m,I(l-1)),r=(a.r-1)%d+1;for(int b=r;b<l;b+=d)want[c.h%l].insert(b);}
 int N=0;for(auto&[h,v]:want)for(int b:v)N=max({N,b,(b+j-1)%(l-1)+1});if(N>6000){cout<<" skip"<<l<<"(N="<<N<<")"<<flush;continue;}
 Row row(j,l,N);map<int,set<int>> zeros;for(auto&[h,v]:want){vector<int> exps(v.begin(),v.end());auto ok=row.eval(h,exps);for(int i=0;i<(int)exps.size();i++)if(!ok[i])zeros[h].insert(exps[i]);}
 vector<Case> next;for(auto&c:cs){vector<Prog>newp;for(auto a:c.ps)for(int b:zeros[c.h%l]){auto z=intersect(a,b,l-1);if(z)newp.push_back(*z);}sort(newp.begin(),newp.end(),[](auto a,auto b){return tie(a.m,a.r)<tie(b.m,b.r);});newp.erase(unique(newp.begin(),newp.end(),[](auto a,auto b){return a.r==b.r&&a.m==b.m;}),newp.end());if(!newp.empty()){c.ps=move(newp);next.push_back(move(c));}}
 cs.swap(next);I n2=0;for(auto&c:cs)n2+=c.ps.size();cout<<" mod"<<l<<":"<<cs.size()<<"/"<<n2<<flush;}
 cout<<"\n";for(auto&c:cs){remaining+=c.ps.size();for(auto a:c.ps)cout<<" REMAIN "<<j<<" "<<c.h<<" "<<a.r<<" "<<a.m<<"\n";}cout<<flush;if(j>H/p)break;}
 cout<<"TOTAL H="<<H<<" initial="<<initial<<" remaining="<<remaining<<"\n";return remaining!=0;}
