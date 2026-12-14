#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <set>
#include <map>
#include <cstdint>
#include <chrono>
#include <cassert>
using namespace std;
using A4=array<int,4>;using Vec=vector<uint8_t>;
const array<A4,5> shapes={{{4,5,6,8},{4,5,8,9},{4,5,8,10},{4,5,8,12},{4,5,8,14}}};
struct Prof{int Q,r;array<int,16> d;}; vector<Prof> profs[5];
struct Group{int type,t,n;}; vector<Group> groups; int pivot;
struct Data{int e,y;Vec x;}; vector<Data> records;
struct Mon{array<int,4> ix;int d;};vector<Mon> mons[5];
long long tested=0,dead=0,visits=0;map<pair<int,int>,long long>wins;int P=5;
int inv[5]={0,1,3,2,4};uint8_t upd[5][5][5];
int hit(int w,int g){return __builtin_parity(w&g);}
int nib(unsigned c,int s){return (c>>(4*s))&15;}
void genProfs(int sh){A4 E=shapes[sh];vector<int> U;for(int g=4;g<16;g++)if(find(E.begin(),E.end(),g)==E.end())U.push_back(g);
 for(int r=4;r>=0;r--){set<array<int,16>>seen;for(int Q=0;Q<256;Q++)if(__builtin_popcount(Q)==r){Prof pr{Q,r,{}};pr.d.fill(-1);bool ok=true;for(int w=0;w<16;w++){int gap=0;for(int i=0;i<8;i++)if(hit(w,U[i]))gap+=((Q>>i)&1)?-1:1;if(gap<0){ok=false;break;}int u=0;for(int i=0;i<4;i++)u|=hit(w,E[i])<<i;int d=4-r-gap;int parity=(r+__builtin_popcount(u))&1;if((d&1)!=parity)d--;pr.d[u]=max(pr.d[u],d);}if(ok&&seen.insert(pr.d).second)profs[r].push_back(pr);}}
}
void genData(int i,int sum,int e,Vec& x,bool empty,bool full,int comp){
 if(i==(int)groups.size()){if(sum%5==0&&comp<=0)records.push_back({e,empty?1:full?4:0,x});return;}
 auto g=groups[i];for(int k=0;k<=g.n;k++){int cc=comp;if(cc==0)cc=2*k-g.n;if(cc>0)continue; // choose lexicographically <= complementary count tuple
  if(i!=pivot)x.push_back((k+15-3*g.n)%5);genData(i+1,(sum+g.t*k)%5,e^((k&1)<<g.type),x,empty&&k==0,full&&k==g.n,cc);if(i!=pivot)x.pop_back();}
}
void genMon(int d,int i,int lo,int n,array<int,4>& ix){if(i==d){mons[d].push_back({ix,d});return;}for(int x=lo;x<n;x++){ix[i]=x;genMon(d,i+1,x,n,ix);}}
int colcount(const Prof &pr){int s=0;for(int v:pr.d)for(int d=v;d>=0;d-=2)s+=mons[d].size();return s;}
bool inconsistent(const Prof &pr){int n=colcount(pr);if((int)records.size()<n/3)return false; // optional safe skip only: not a proof of consistency
 vector<pair<int,Mon>> columns;for(int u=0;u<16;u++)for(int d=pr.d[u];d>=0;d-=2)for(auto m:mons[d])columns.push_back({u,m});
 vector<Vec> basis(n);vector<int> piv;Vec row(n+1);for(auto &a:records){visits++;for(int j=0;j<n;j++){auto [u,m]=columns[j];int v=1;for(int k=0;k<m.d;k++)v=v*a.x[m.ix[k]]%5;if(hit(u,a.e)&&v)v=5-v;row[j]=v;}row[n]=a.y;if(pr.r%2==0&&a.y==4)row[n]=1;
  for(int j:piv){int z=row[j];if(z){auto &b=basis[j];for(int l=j;l<=n;l++)row[l]=upd[z][row[l]][b[l]];}}
  int j=0;while(j<n&&!row[j])j++;if(j==n){if(row[n])return true;continue;}
  int v=inv[row[j]];for(int l=j;l<=n;l++)row[l]=row[l]*v%5;basis[j]=row;piv.insert(lower_bound(piv.begin(),piv.end(),j),j);
 }
 return false;
}
int main(int argc,char**argv){int sh=atoi(argv[1]);string input=argv[2],output=argv[3];int mind=argc>4?atoi(argv[4]):2;for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)upd[a][b][c]=(b+25-a*c)%5;
 genProfs(sh);for(int r=4;r>=0;r--)cout<<"profiles r="<<r<<" "<<profs[r].size()<<endl;
 ifstream in(input);ofstream out(output);A4 m;array<unsigned,4> f;auto start=chrono::steady_clock::now();
 while(in>>m[0]>>m[1]>>m[2]>>m[3]>>f[0]>>f[1]>>f[2]>>f[3]){tested++;groups.clear();for(int i=0;i<4;i++)for(int t=0;t<5;t++){int n=nib(f[i],t);while(n){int k=min(n,4);groups.push_back({i,t,k});n-=k;}}
  pivot=-1;for(int i=0;i<(int)groups.size();i++)if(groups[i].t){pivot=i;break;}assert(pivot>=0);
  records.clear();Vec x;genData(0,0,0,x,true,true,0); // all complementary pairs represented; endpoints empty selected
  for(int d=0;d<=4;d++){mons[d].clear();array<int,4> ix{};genMon(d,0,0,groups.size()-1,ix);}
  bool kill=false;for(int r=4;r>=mind&&!kill;r--){vector<int> order(profs[r].size());for(int j=0;j<(int)order.size();j++)order[j]=j;sort(order.begin(),order.end(),[&](int a,int b){return colcount(profs[r][a])<colcount(profs[r][b]);});for(int j:order)if(inconsistent(profs[r][j])){wins[{r,profs[r][j].Q}]++;kill=true;break;}}
  if(kill)dead++;else{for(int i:m)out<<i<<' ';for(int i=0;i<4;i++)out<<f[i]<<(i==3?'\n':' ');}
  if(tested%500==0){cout<<"tested="<<tested<<" dead="<<dead<<" survive="<<tested-dead<<" rows="<<visits<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;out.flush();}
 }
 cout<<"DONE tested="<<tested<<" dead="<<dead<<" survive="<<tested-dead<<" rows="<<visits<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;for(auto [k,v]:wins)cout<<"win r="<<k.first<<" Q="<<k.second<<" n="<<v<<endl;
}
