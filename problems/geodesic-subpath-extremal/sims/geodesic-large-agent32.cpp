// Independent exact affine complete-cut verifier for P15. No imports from prior agents.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using Z=boost::multiprecision::cpp_int; using W=vector<int>;
struct Pair {Z c,d;};
Z c2(int a){return a*(a-1)/2;}
Z pref(const W&w,int j=0){Z f=1;for(int i=(int)w.size()-1;i>=j;i--)f=1+w[i]*f;return f;}
Z score(const W&w){Z s=0;for(int i=0;i<(int)w.size();i++){Z p=1;for(int j=i;j<(int)w.size();j++){p*=w[j];s+=p;}if(i)s+=Z(w[i-1])*w[i]*(w[i-1]+w[i]-2)/2;}return s;}
W canonical(int n){W w={1,2};if(n%3==1)w.push_back(2);int k=(n-(n%3==0?6:n%3==1?10:8))/3;assert(k>=0);w.insert(w.end(),k,3);if(n%3!=0)w.push_back(2);w.push_back(2);w.push_back(1);return w;}
struct Bound {vector<Z> f,g,p,u,cnt,ideal,loss; vector<W> w;vector<vector<Z>> arm,nonideal,exc;int N;
 Bound(int n):N(n){f.resize(n+1);g.resize(n+1);p.resize(n+1);u.resize(n+1);cnt.resize(n+1);ideal.resize(n+1);loss.resize(n+1);w.resize(n+1);f[0]=cnt[0]=1;
  for(int m=1;m<=n;m++){
   vector<Z> vals;for(int a=1;a<=m;a++){vals.push_back(1+a*f[m-a]);if(g[m-a]>0)vals.push_back(1+a*g[m-a]);}
   sort(vals.begin(),vals.end(),greater<Z>());f[m]=vals[0];for(auto&v:vals)if(v<f[m]){g[m]=v;break;}
   for(int a=1;a<=m;a++)if(1+a*f[m-a]==f[m]){cnt[m]+=cnt[m-a];w[m]=w[m-a];w[m].insert(w[m].begin(),a);}
   if(m>=5){assert(cnt[m]==1);for(int a:w[m])assert(a<=3);}
   ideal[m]=score(w[m]);if(w[m].size()>=2){Z x=1;for(int i=0;i+1<(int)w[m].size();i++){Z L=x*pref(w[m],i+2);if(!loss[m]||L<loss[m])loss[m]=L;x*=w[m][i];}}
  }
  for(int t=0;t<=n;t++)for(int i=0;i<=t;i++)p[t]=max(p[t],Z(f[i]*f[t-i]));
  for(int m=1;m<=n;m++){Z x=0;for(int d=0;d<m;d++)x=max(x,Z(1+d*f[m-1-d]+c2(d)*p[m-1-d]));u[m]=u[m-1]+x;}
  arm.resize(n+1);nonideal.resize(n+1);exc.resize(n+1);
  for(int m=1;m<=n;m++){
   arm[m].resize(m+1);nonideal[m].resize(m+1);exc[m].resize(m+1);
   for(int a=1;a<=m;a++){
    arm[m][a]=Z(a)*f[m-a];nonideal[m][a]=arm[m][a];exc[m][a]=c2(a)*p[m-a];
    if(m>=5&&w[m][0]==a){assert(loss[m]>0);nonideal[m][a]=max(Z(a*g[m-a]),Z(arm[m][a]-loss[m]));}
   }
  }
 }
 bool cert(int n,int m,int a,int b,const Z&K){int l=n-m;if(m<5||l<5)return false;const Z &A=arm[m][a],&B=arm[l][b],&C=nonideal[m][a],&D=nonideal[l][b];Z X=u[m]+b*exc[m][a],Y=u[l]+a*exc[l][b];
  if(C*D+X+Y>=K)return false;
  if(w[m][0]==a&&A*D+ideal[m]+b*c2(a)+Y>=K)return false;
  if(w[l][0]==b&&C*B+X+ideal[l]+a*c2(b)>=K)return false;
  return true;
 }
 void ideals(int n,const Z&K){W can=canonical(n),rev=can;reverse(rev.begin(),rev.end());for(int m=5;m<=n-5;m++){W a=w[m];reverse(a.begin(),a.end());a.insert(a.end(),w[n-m].begin(),w[n-m].end());Z s=score(a);assert(s<=K);if(s==K)assert(a==can||a==rev);}}
};
struct CutDP{
 int n; vector<vector<vector<unsigned char>>> good; Z K;Bound&B;
 CutDP(int n,Bound&b):n(n),K(score(canonical(n))),B(b){good.resize(n+1);for(int s=1;s<n;s++){good[s].resize(s+1);for(int a=1;a<=s;a++){good[s][a].resize(n-s+1);for(int w=1;w<=n-s;w++)good[s][a][w]=B.cert(n,s,a,w,K);}}B.ideals(n,K);}
 Z compute(int dir=0,int p=0,int k=0){vector<vector<vector<Pair>>> dp(n+1);for(int s=1;s<=n;s++)dp[s].resize(s+1);for(int a=1;a<=n;a++)dp[n][a]={{1,0}};
  for(int s=n-1;s>=1;s--)for(int a=1;a<=s;a++){
   vector<Pair> cand;Z best0=0,bestRow=0;
   for(int b=1;b<=n-s;b++){
    bool bad=(dir==1&&s-a>=p&&s<=k)||(dir==2&&n-s-b>=p&&n-s<=k);
    bool incomplete=good[s][a][b];if((bad||incomplete)&&a==1)continue;
    for(auto &v:dp[s+b][b]){
     Z A=1+b*v.c+(b-1)*v.d;
     if(bad){bestRow=max(bestRow,Z(A-1));if(b>=2)best0=max(best0,Z(1+(b-1)*(v.c+v.d)));}
     else if(incomplete)cand.push_back({1+(b-1)*(v.c+v.d),v.c});
     else best0=max(best0,A);
    }
   }
   // The suffix can end here. Width sequences with unused mass are a safe relaxation.
   cand.push_back({max(Z(1),best0),0});if(bestRow>0)cand.push_back({1,bestRow});
   sort(cand.begin(),cand.end(),[](const Pair&x,const Pair&y){return x.c!=y.c?x.c>y.c:x.d>y.d;});
   Z mx=-1;for(auto &v:cand){Z q=v.c+v.d;if(q>mx){dp[s][a].push_back(v);mx=q;}}
  }
  Z res=0;for(auto &v:dp[1][1])res=max(res,v.c);return res;
 }
 bool prove(int p,int k,const Z&D){if(p<=0||2*k>=n)return false;Z target=2*K-n;Z L=compute(1,p,k),R=compute(2,p,k);Z mid=min(D,Z(2*B.f[n-p-1]));Z sum=2*k*D+(n-2*k)*mid;if(n*L<target&&n*R<target&&sum<target){cout<<n<<" two-window "<<p<<" "<<k<<" "<<n*L<<" "<<n*R<<" "<<sum<<" "<<target<<endl;return true;}return false;}
};
int main(int argc,char**argv){int first=argc>1?atoi(argv[1]):115,last=argc>2?atoi(argv[2]):239;Bound B(last);vector<pair<int,int>> win={{16,38},{17,40},{17,39},{16,42},{17,44},{17,43},{15,46},{16,48},{16,47},{15,51},{16,53},{16,52},{15,57},{14,58},{15,57},{13,63},{0,0},{14,63}};
 for(int n=first;n<=last;n++){CutDP q(n,B);Z D=q.compute(),target=2*q.K-n;if(n*D<target){cout<<n<<" direct "<<n*D<<" "<<target<<endl;continue;}bool ok=false;if(n>=115&&n<=132){auto[p,k]=win[n-115];ok=q.prove(p,k,D);}if(!ok){cout<<n<<" UNRESOLVED "<<n*D<<" "<<target<<endl;return 1;}}
 cout<<"PASS "<<first<<".."<<last<<endl;
}
