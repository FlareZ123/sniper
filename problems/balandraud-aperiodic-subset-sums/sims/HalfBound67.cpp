// A67: pair-colour-aware invalid lifts and recursive strong-half payments.
#define main bootstrap_main
#include "Improve67.cpp"
#undef main
#include <numeric>
#include <array>
int T(int a){return a*(a+1)/2;}
int cd(int a,int b){assert(b>0);return (a+b-1)/b;}
bool prime(int h){if(h<2)return false;for(int d=2;d*d<=h;++d)if(h%d==0)return false;return true;}
int fbase(int p,int v){return max(F(p+v),T(p)+F(v));}
// Prime-fibre mass: sum min(h,f+b_i-1), b_i in [1,h], sum b_i >= B.
int mass(int h,int f,int z,int B){assert(h>1&&f>0&&f<h);int x=max(0,B-z);return f*z+(h-f)*(x/(h-1))+min(h-f,x%(h-1));}
// Compute necessary lower projection support. W contains P true paired representatives and V singles,
// aligned into k nonself opposite bins. Its original partners supply the opposing P actual terms.
int project(const Row&r,const Div&H,int a,int P,int V,int hquot){
 int c=P+V,h=H.h,q=hquot,E=H.ex[a],L=h%2?h:h/2;if(h%2&&H.B>=2)L=min(L,h-F(a));if(E<0||L<1)return q;
 // A subgroup divisor excess permits trimming duplicates; the remaining signed bins have cap h/d.
 int z=Z(c,cd(L,2));
 for(int di:H.divs){auto&J=r.D[di];int e=J.ex[J.h==h?a:0];if(e<0)return q;int t=min(c,e);z=max(z,Z(c-t,cd(h/J.h,2))+t);}
 if(h%2&&H.B>=4){int v=Z(c,cd(min(L,h/2),2));for(int n=h/2+1;n<=L;++n){int t=min(c,max(0,n-2*cd(h-n,2)));v=min(v,Z(c-t,cd(h-n,2))+t);}z=max(z,v);}
 int ans=q;for(int k=1;k<=min(c,(q-1)/2);++k){
  if(c>k*L||c-k+max(0,P-k)>E)continue;
  if(h%2&&H.B>=4&&k>=2&&c>k*(h/2)+1)continue;
  // In each signed layer one nonzero projection from each bin is distinct.
  int x=max(z,F(k)+c-k);
  if(prime(q)){// Split signed layers into antisymmetric one-sign layers; convex triangular sums.
   int v=c/L,w=c%L;x=max(x,1+(L-w)*T(v)+w*T(v+1));x=max(x,T(k)+1+c-k);
  }
  ans=min(ans,x);
 }
 return ans;
}
struct HalfDP{
 const Row&r;int L[36][10]{};int maxa;
 HalfDP(const Row&R):r(R){maxa=0;for(auto&H:r.D)maxa=max(maxa,H.a.back());}
 int invalid(int p,int v){
  int s=p+v,M=r.M,ans=M/2+1;
  for(auto&H:r.D){int h=H.h,q=H.q;if(h<3)continue;
   for(int pi=0;pi<=p;++pi)for(int vi=1;vi<=v;++vi){int aW=pi+vi,c=s-aW,a0=2*pi+vi;if(c<=0||a0>H.a.back()||c>=q-1)continue;
    if(h%2==0){if(2*aW+1>h/2+1)continue;}else if(2*aW+1>h)continue;
    int f=fbase(pi,vi);if(prime(h))f=max(f,T(aW)+1);if(h%2&&aW>=3)f=max(f,aW+4);
    int I=M;for(int di:H.divs){int d=r.D[di].h;if(d==2)continue;int rd=1;while((1<<rd)<=d/2)++rd;if(rd>aW||(d%2==0&&aW<=r.b(2)))continue;
     int C=max(d/2+1,F(rd));if(prime(d))C=max(C,T(rd)+1);if(d%2&&rd>=3)C=max(C,rd+4);I=min(I,(h/d)*C);}
    if(I==M)continue;
    f=max(f,I);if(f>=h)continue;
    for(int a=a0;a<=H.a.back();++a){if(h%2==0&&a<=r.b(2)&&F(a)>h/2)continue;
     int z=project(r,H,a,p-pi,v-vi,q);if(z<q)ans=min(ans,prime(h)?mass(h,f,z,fbase(p-pi,v-vi)):f*z);
    }
   }
  }
  return ans;
 }
 bool boundary(int p,int v,int b,int bp,int bv){int s=p+v,e=2*s+1,n=r.M,d=min(b,n-b);if(e>n/2||s<4)return true;int ap=p?b-bp:0,av=v?b-bv:0;if((p&&ap<=0)||(v&&av<=0))return false;int a=max(ap,av),prev=0,t0=0;ll W=0,tot=0;
  vector<int>cost;for(int i=0;i<2*p;++i)cost.push_back(ap);for(int i=0;i<2*v;++i)cost.push_back(av);sort(cost.begin(),cost.end());
  for(int j=1;j<=n;++j){int k=j==1?e-1:(prev>=n-2?n-1:max(prev,min(n-2,j*(e+1)-3)));int t=min(k,2*d-1);
   if(j==1){for(int i=0;i<t;++i){W+=cost[i];if(1LL*d*(i+1-d+1)>W)return false;}for(int x:cost)tot+=min(x,d);}else{W+=1LL*j*a*(t-t0);if(1LL*d*(t-d+1)>W)return false;tot+=1LL*(k-prev)*min(d,j*a);}
   prev=k;t0=t;if(k==n-1)return tot>=1LL*b*(n-b);
  }assert(false);return true;
 }
 int get(int p,int v){assert(p>=0&&p<36&&v>=0&&v<10);int&sL=L[p][v];if(sL)return sL;int s=p+v,b=fbase(p,v);if(v==0||s<=3)return sL=T(s)+1; // paired core valid; small antisymmetric direct
  if(2*p+v<=maxa)return sL=b; // do not assume generation in smaller states
  b=max(b,min(T(s)+1,invalid(p,v)));int bp=p?get(p-1,v):0,bv=v?get(p,v-1):0;
  b=max(b,max(p?bp+1:0,v?bv+1:0));for(;b<=T(s);++b)if(boundary(p,v,b,bp,bv))break;return sL=b;
 }
};
int main(int argc,char**argv){int lo=argc>1?stoi(argv[1]):31,hi=argc>2?stoi(argv[2]):63;string line;ll rows=0,ns=0,outrows=0,outns=0;map<int,ll>stats;int minodd=1000;while(getline(cin,line)){if(line.empty()||line[0]=='#')continue;istringstream in(line);int m,M,u,N;if(!(in>>m>>M>>u))return 2;if(m<lo||m>hi||M%3)continue;++rows;vector<int>out;while(in>>N){++ns;Row r(m,M,u,N);r.bootstrap();if(r.capacity()<0){++stats[1];continue;}bool strong=r.ternary;for(auto&H:r.D)if(H.h%2){minodd=min(minodd,H.B);if(H.B<4)strong=false;}
 if(!strong){out.push_back(N);++stats[2];continue;}HalfDP dp(r);bool ok=true;int p=r.p;for(int v=0;v<=u/2;++v){int b=dp.get(p,v),c=dp.get(p,u-v);if(b+c-1>N){ok=false;break;}}
 if(!ok){++stats[3];continue;}
 // A125's critical-support atom, now on the exact finite residual (no single missing point).
 // p paired directions and the singleton have boundaries <=p on B=Sigma(P).
 if(u==1 && N== (p+1)*(p+1) && M-N>=2 && 2*p>dp.maxa &&
    dp.get(p,0)==T(p)+1 && dp.get(p,1)>=T(p+1) &&
    dp.get(p-1,0)>=T(p-1)+1 && T(p)+1>p && M-(T(p)+1)>p &&
    T(p)+1>=3 && T(p)+1<M-3){++stats[4];continue;}
 out.push_back(N);++stats[0];}
 if(!out.empty()){++outrows;outns+=out.size();cout<<m<<'\t'<<M<<'\t'<<u;for(int n:out)cout<<'\t'<<n;cout<<'\n';}}
 cerr<<"rows="<<rows<<" N="<<ns<<" survivors="<<outrows<<"/"<<outns<<" minodd="<<minodd;for(auto [k,v]:stats)cerr<<" gate"<<k<<"="<<v;cerr<<"\n";return 0;}
