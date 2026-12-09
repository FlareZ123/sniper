#include <bits/stdc++.h>
using namespace std;
int bin(int n,int k){if(k<0||k>n)return 0;int b=1;for(int i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
int sh(int m,int r){int s=0;for(int i=r;i>=1&&m;i--){int a=i;while(bin(a+1,i)<=m)a++;m-=bin(a,i);s+=bin(a,i-1);}assert(!m);return s;}
struct Node{int s,v;};
struct Table{int amax,bmax;vector<vector<Node>> t;Table(int a,int b):amax(a),bmax(b),t((a+1)*(b+1)){} vector<Node>&at(int a,int b){return t[a*(bmax+1)+b];}};
int main(int argc,char**argv){
 const int n=13,h=6,w=3,cap=1716;
 vector<int>C(n+1);vector<vector<int>>up(n);
 for(int j=0;j<=n;j++)C[j]=bin(n,j);
 for(int j=0;j<n;j++)for(int x=0;x<=C[j];x++)up[j].push_back(sh(x,n-j));
 int B=C[h],R=1<<(n-1),threshold=0;
 // rank bound using projection-square estimate p=2/(h+2),lambda=2/[3(h+1)]
 long long den=3LL*(h+1)*(h+2)*B;
 for(int s=0;s<=B;s++){
  long long num=2LL*(h+2)*B*s+(6LL*(h+1)-2LL*(h+2))*s*s;
  if(R+(w-2)*s+num/den<=w*B)threshold=s;
 }
 cout<<"n="<<n<<" w="<<w<<" threshold="<<threshold<<" cap="<<cap<<endl;
 vector<Table> dp;dp.emplace_back(0,0);dp.emplace_back(0,C[2]);
 for(int b=0;b<=C[2];b++){int d=up[n-2][b],v=C[1]-d+1-up[n-1][d];dp[1].at(0,b).push_back({0,v});}
 for(int j=2;j<=h;j++){
  dp.emplace_back(C[j],C[j+1]);auto &cur=dp[j];auto &prev=dp[j-1];long long states=0,nodes=0,steps=0;int maxnodes=0;
  for(int a=0;a<=C[j];a++)for(int b=0;b<=C[j+1];b++){
   int q=up[n-j-1][b],v=C[j]-a-q;if(v<0)continue;vector<int> best(a+1,-1);
   for(int c=0;c<=prev.amax;c++){int p=up[j-1][c];if(p>a)break;int t=a-p,d=t+q;if(j==h&&t>cap)continue;for(auto x:prev.at(c,d)){++steps;best[x.s+t]=max(best[x.s+t],x.v+v+w*t);}}
   int bestv=-1;auto &out=cur.at(a,b);for(int s=a;s>=0;s--)if(best[s]>bestv){bestv=best[s];out.push_back({s,bestv});}if(!out.empty()){states++;nodes+=out.size();maxnodes=max(maxnodes,(int)out.size());}
  }
  cout<<"j="<<j<<" states="<<states<<" nodes="<<nodes<<" maxnodes="<<maxnodes<<" transitions="<<steps<<endl;
 }
 int mx=-1;array<int,4> arg{};long long pairs=0;auto &tab=dp[h];
 struct Prof{int s,v;array<int,7> t;};
 auto enumerate=[&](int a,int b,int mins,int minv){vector<Prof> res;array<int,7> ts{};
  auto go=[&](auto&&self,int j,int a,int b,int s,int v)->void{
   bool ok=false;for(auto z:dp[j].at(a,b))if(s+z.s>=mins&&v+z.v>=minv){ok=true;break;}if(!ok)return;
   if(j==1){for(auto z:dp[1].at(a,b))if(s+z.s>=mins&&v+z.v>=minv)res.push_back({s+z.s,v+z.v,ts});return;}
   int q=up[n-j-1][b],base=C[j]-a-q;
   for(int c=0;c<=dp[j-1].amax;c++){int p=up[j-1][c];if(p>a)break;int t=a-p,d=t+q;ts[j]=t;self(self,j-1,c,d,s+t,v+base+w*t);}
  };go(go,h,a,b,0,0);return res;};
 long long badstates=0,profiles=0,rawpairs=0;int mmin=99999,mmax=0,smin=99999,smax=0;vector<int> maxv(B+1,-1);vector<array<int,14>> env(B+1);vector<vector<pair<int,array<int,14>>>> plist(B+1);
 auto defect=[&](int m){if(m<1<<h)return 0;long long num=2LL*(h+2)*B*m+(6LL*(h+1)-2LL*(h+2))*m*m;return min<int>({m-(1<<h)+1,2*m/(h+2),int(num/den)});};

 for(int a=0;a<=B;a++)for(int b=0;b<=a;b++){
  if(a+up[h][b]>B||b+up[h][a]>B||a+b<=threshold)continue;
  auto&A=tab.at(a,b);auto&D=tab.at(b,a);int k=-1;bool bad=false;for(int i=(int)A.size()-1;i>=0;i--){auto x=A[i];while(k+1<(int)D.size()&&D[k+1].s+x.s>threshold)++k;if(k<0)continue;++pairs;int v=x.v+D[k].v;if(v>w*B)bad=true;if(v>mx){mx=v;arg={a,b,x.s,D[k].s};}}
  if(!bad)continue;++badstates;
  assert(!A.empty()&&!D.empty());
  int sa=A.front().s,sb=D.front().s,va=A.back().v,vb=D.back().v;
  auto aa=enumerate(a,b,threshold+1-sb,w*B+1-vb),bb=enumerate(b,a,threshold+1-sa,w*B+1-va);
  rawpairs+=1LL*aa.size()*bb.size();
  for(auto&x:aa)for(auto&y:bb){int ss=x.s+y.s,v=x.v+y.v;if(ss<=threshold||v<=w*B)continue;int m=max(x.t[h],y.t[h]);if(R+(w-2)*ss+defect(x.t[h])+defect(y.t[h])<=w*B)continue;
   array<int,14> t{},l{},d{},c{};for(int j=2;j<=h;j++){t[j]=x.t[j];t[n-j]=y.t[j];}
   bool valid=true;for(int j=0;j<=n;j++){if(j)l[j]=t[j]+up[j-1][l[j-1]];else l[j]=t[j];if(l[j]>C[j]){valid=false;break;}}
   if(!valid)continue;for(int j=n;j>=0;j--){if(j<n)d[j]=t[j]+up[n-j-1][d[j+1]];else d[j]=t[j];if(d[j]>C[j]||l[j]+d[j]-t[j]>C[j]||t[j]+t[n-j]>C[j]){valid=false;break;}}
   if(!valid)continue;
   // Reverse complement if upper central count larger.
   if(t[h]<t[h+1]){reverse(t.begin(),t.end());reverse(l.begin(),l.end());reverse(d.begin(),d.end());swap(l,d);}
   for(int j=0;j<=n;j++)c[j]=(j<h?d[j]-t[j]:(j>h?l[j]-t[j]:0));
   int vv=0;for(int j=0;j<=n;j++)vv+=C[j]-l[j]-d[j]+t[j]+w*t[j];assert(vv==v);
   profiles++;mmin=min(mmin,m);mmax=max(mmax,m);smin=min(smin,ss);smax=max(smax,ss);maxv[m]=max(maxv[m],v);for(int j=0;j<=n;j++)env[m][j]=max(env[m][j],c[j]);
   plist[m].push_back({v,c});
  }
 }
 cerr<<"badstates="<<badstates<<" rawpairs="<<rawpairs<<" profiles="<<profiles<<" m="<<mmin<<".."<<mmax<<" s="<<smin<<".."<<smax<<"\n";
 ofstream f("profiles13.txt");for(int m=0;m<=B;m++)if(maxv[m]>=0){f<<m<<" "<<maxv[m];for(int c:env[m])f<<" "<<c;f<<"\n";}
 ofstream g("profileall13.txt");for(int m=0;m<=B;m++){auto &a=plist[m];sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());for(auto &p:a){g<<m<<" "<<p.first;for(int c:p.second)g<<" "<<c;g<<"\n";}}

 assert(threshold==895&&profiles==29600&&mmin==778&&mmax==1024);
 cout<<"max="<<mx<<" target="<<w*B<<" pairs="<<pairs<<" arg="<<arg[0]<<","<<arg[1]<<","<<arg[2]<<","<<arg[3]<<endl;
}
