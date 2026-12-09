// Exact integer Pareto certificate for weakly incomparable uncomplemented families.
// g++ -O3 -std=c++17 verify_shadow_pareto.cpp -o check
// ./check 9 3; ./check 11 3; ./check 13 4
#include <bits/stdc++.h>
using namespace std;
int bin(int n,int k){if(k<0||k>n)return 0;int b=1;for(int i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
int sh(int m,int r){int s=0;for(int i=r;i>=1&&m;i--){int a=i;while(bin(a+1,i)<=m)a++;m-=bin(a,i);s+=bin(a,i-1);}assert(!m);return s;}
struct Node{int s,v;};
struct Table{
 int amax,bmax;vector<vector<Node>> t;
 Table(int a,int b):amax(a),bmax(b),t((a+1)*(b+1)){}
 vector<Node>&at(int a,int b){return t[a*(bmax+1)+b];}
};
int main(int argc,char**argv){
 int n=argc>1?atoi(argv[1]):11,h=n/2,w=argc>2?atoi(argv[2]):3;
 assert(n%2&&n>=7&&n<=13&&w>=3&&w<=10);
 vector<int>C(n+1);vector<vector<int>>up(n);
 for(int j=0;j<=n;j++)C[j]=bin(n,j);
 for(int j=0;j<n;j++)for(int x=0;x<=C[j];x++)up[j].push_back(sh(x,n-j));
 int B=C[h],R=1<<(n-1),threshold=(w*B-R)*(h+2)/((w-2)*(h+2)+2);
 cout<<"n="<<n<<" w="<<w<<" threshold="<<threshold<<endl;
 vector<Table> dp;dp.emplace_back(0,0);dp.emplace_back(0,C[2]);
 for(int b=0;b<=C[2];b++){
  int d=up[n-2][b],v=C[1]-d+1-up[n-1][d];
  dp[1].at(0,b).push_back({0,v});
 }
 for(int j=2;j<=h;j++){
  dp.emplace_back(C[j],C[j+1]);auto &cur=dp[j];auto &prev=dp[j-1];
  long long states=0,nodes=0,steps=0;int maxnodes=0;
  for(int a=0;a<=C[j];a++)for(int b=0;b<=C[j+1];b++){
   int q=up[n-j-1][b],v=C[j]-a-q;if(v<0)continue;vector<int> best(a+1,-1);
   for(int c=0;c<=prev.amax;c++){
    int p=up[j-1][c];if(p>a)break;int t=a-p,d=t+q;
    for(auto x:prev.at(c,d)){++steps;best[x.s+t]=max(best[x.s+t],x.v+v+w*t);}
   }
   int bestv=-1;auto &out=cur.at(a,b);
   for(int s=a;s>=0;s--)if(best[s]>bestv){bestv=best[s];out.push_back({s,bestv});}
   if(!out.empty()){states++;nodes+=out.size();maxnodes=max(maxnodes,(int)out.size());}
  }
  cout<<"j="<<j<<" states="<<states<<" nodes="<<nodes<<" maxnodes="<<maxnodes<<" transitions="<<steps<<endl;
 }
 int mx=-1;array<int,4> arg{};long long pairs=0;auto &tab=dp[h];
 for(int a=0;a<=B;a++)for(int b=0;b<=a;b++){
  if(a+up[h][b]>B||b+up[h][a]>B||a+b<=threshold)continue;
  auto&A=tab.at(a,b);auto&D=tab.at(b,a);int k=-1;
  for(int i=(int)A.size()-1;i>=0;i--){
   auto x=A[i];while(k+1<(int)D.size()&&D[k+1].s+x.s>threshold)++k;
   if(k<0)continue;++pairs;int v=x.v+D[k].v;
   if(v>mx){mx=v;arg={a,b,x.s,D[k].s};}
  }
 }
 cout<<"max="<<mx<<" target="<<w*B<<" pairs="<<pairs<<" arg="<<arg[0]<<","<<arg[1]<<","<<arg[2]<<","<<arg[3]<<endl;
 if(mx>w*B){cout<<"UNRESOLVED"<<endl;return 1;}
 cout<<"PASS"<<endl;
}
