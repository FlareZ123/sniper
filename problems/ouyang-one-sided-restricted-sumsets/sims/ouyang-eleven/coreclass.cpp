#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using ll=long long; using P=pair<ll,ll>; using Row=array<int,8>;
const int Q=257; int inv[Q];
int mod(int a){a%=Q;return a<0?a+Q:a;}
ll det(vector<vector<ll>> a){int n=a.size();ll sign=1,prev=1;for(int k=0;k<n-1;k++){int i=k;while(i<n&&!a[i][k])i++;if(i==n)return 0;if(i!=k){swap(a[i],a[k]);sign=-sign;}ll piv=a[k][k];for(int i=k+1;i<n;i++)for(int j=k+1;j<n;j++){ll num=a[i][j]*piv-a[i][k]*a[k][j];assert(num%prev==0);a[i][j]=num/prev;}for(int i=k+1;i<n;i++)a[i][k]=0;prev=piv;}return sign*a[n-1][n-1];}
ll cross(P a,P b){return a.first*b.second-a.second*b.first;}
P sub(P a,P b){return {a.first-b.first,a.second-b.second};}
vector<P> canonical(vector<P> a){set<P>D;for(auto x:a)for(auto y:a)D.insert(sub(x,y));vector<P>d(D.begin(),D.end());ll g=0;for(auto x:d)for(auto y:d)g=gcd(g,abs(cross(x,y)));assert(g>0);vector<P>best;
 for(auto x:d)for(auto y:d){ll k=cross(x,y);if(abs(k)!=g)continue;vector<P>b;ll xmin=1e9,ymin=1e9;for(auto z:a){ll u=cross(z,y),v=cross(x,z);assert(u%k==0&&v%k==0);u/=k;v/=k;xmin=min(xmin,u);ymin=min(ymin,v);b.push_back({u,v});}for(auto&z:b){z.first-=xmin;z.second-=ymin;}sort(b.begin(),b.end());if(best.empty()||b<best)best=b;}
 assert(!best.empty());return best;}
int main(int argc,char**argv){for(int i=1;i<Q;i++)for(int j=1;j<Q;j++)if(i*j%Q==1){inv[i]=j;break;}ifstream f(argv[1]);ofstream o(argv[2]);set<vector<P>> M1,M2;map<pair<int,int>,int> counts;int p,D,r,span,n=0;while(f>>p>>D>>r>>span){array<int,9>b,c;for(int&x:b)f>>x;for(int&x:c)f>>x;assert(p==Q);n++;if(r==7){vector<P>a;for(int x:c)a.push_back({x,0});set<int>d;for(int x:c)for(int y:c)d.insert(x-y);assert((int)d.size()==D&&2*span<Q);M1.insert(a);continue;}assert(r==6);array<int,Q> ii,jj;ii.fill(-1);Row piv[8]={};vector<int> pc;vector<Row> rows,base;
 for(int i=0;i<9;i++)for(int j=0;j<i;j++){int z=b[i]-b[j],u=i,v=j;if(z>Q/2){z=Q-z;swap(u,v);}if(ii[z]<0){ii[z]=u;jj[z]=v;continue;}int a[9]={};a[u]++;a[v]--;a[ii[z]]--;a[jj[z]]++;Row row;copy(a+1,a+9,row.begin());rows.push_back(row);Row tmp=row;for(int k=0;k<8;k++){tmp[k]=mod(tmp[k]);if(!tmp[k])continue;if(piv[k][k]){int z=tmp[k];for(int l=k;l<8;l++)tmp[l]=mod(tmp[l]-z*piv[k][l]);}else{int z=inv[tmp[k]];for(int l=k;l<8;l++)piv[k][l]=mod(tmp[l]*z);pc.push_back(k);base.push_back(row);break;}}}
 assert(pc.size()==6);vector<int>fc;for(int i=0;i<8;i++)if(!piv[i][i])fc.push_back(i);assert(fc.size()==2);vector<vector<ll>> Pm(6,vector<ll>(6));for(int i=0;i<6;i++)for(int j=0;j<6;j++)Pm[i][j]=base[i][pc[j]];ll de=det(Pm);assert(de&&abs(de)<=64);vector<P>a(9);a[fc[0]+1].first=de;a[fc[1]+1].second=de;for(int k=0;k<2;k++)for(int j=0;j<6;j++){auto pm=Pm;for(int i=0;i<6;i++)pm[i][j]=-base[i][fc[k]];ll z=det(pm);if(k==0)a[pc[j]+1].first=z;else a[pc[j]+1].second=z;}
 for(auto row:rows){P x={0,0};for(int i=0;i<8;i++){x.first+=row[i]*a[i+1].first;x.second+=row[i]*a[i+1].second;}assert(x==P(0,0));}set<P> ds;for(auto x:a)for(auto y:a)ds.insert(sub(x,y));assert(ds.size()==D);auto can=canonical(a);M2.insert(can);if(n%10000==0)cerr<<n<<" models "<<M1.size()<<" "<<M2.size()<<'\n';}
 for(auto &a:M1){o<<1;for(auto [x,y]:a)o<<' '<<x<<' '<<y;o<<'\n';}for(auto &a:M2){o<<2;for(auto [x,y]:a)o<<' '<<x<<' '<<y;o<<'\n';}cerr<<"total "<<n<<" models "<<M1.size()<<" "<<M2.size()<<'\n';}
