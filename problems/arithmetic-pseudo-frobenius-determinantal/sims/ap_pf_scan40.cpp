#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using C=uint64_t;
int G=24; C cnt[33]{}, ap[33]{}, eq[33]{}, high[33]{}, nonuniq[33]{}; int maxDef=-1000; 
inline bool isgap(U g,int x){return x>=0 && x<64 && ((g>>x)&1);}
int e_dim(U gaps,int F,int m,vector<int>& gs){int lim=F+m; __uint128_t positive=0, sum=0; for(int a=m;a<=lim;a++){if(isgap(gaps,a))continue; positive|=(__uint128_t)1<<a; if(!((sum>>a)&1))gs.push_back(a); sum|=positive<<a;}return gs.size();}
vector<int> pf(U g,int F,int m){U b=g; for(int s=m;s<=F && b;s++)if(!isgap(g,s))b&=~(g>>s);vector<int> p;while(b){int f=__builtin_ctzll(b);b&=b-1;p.push_back(f);}return p;}
bool uniqueh(int h, const vector<int>& a){if(h<0)return false;vector<unsigned char> d(h+1);d[0]=1;for(int x:a)for(int j=x;j<=h;j++)d[j]=min(2,(int)d[j]+d[j-x]);return d[h]==1;}
void logcase(const char* type,int genus,const vector<int>& a,const vector<int>& p,int h){cout<<type<<" g="<<genus<<" h="<<h<<" gens=";for(int x:a)cout<<x<<",";cout<<" pf=";for(int x:p)cout<<x<<",";cout<<endl;}
void dfs(U g,int F,int genus,int m,vector<int> eff){cnt[genus]++;if(genus>=2){auto p=pf(g,F,m);if(p.size()>=2){int d=p[1]-p[0];bool ar=true;for(size_t i=2;i<p.size();i++)if(p[i]-p[i-1]!=d){ar=false;break;}if(ar){ap[genus]++;vector<int> a;int e=e_dim(g,F,m,a);int h=p[0]-d;int delta=(int)p.size()-e+1;if(delta>maxDef){maxDef=delta;logcase("new-max",genus,a,p,h);}if(delta>0){high[genus]++;logcase("AP-TYPE-ABOVE",genus,a,p,h);exit(0);}if(delta==0){eq[genus]++;if(!uniqueh(h,a)){nonuniq[genus]++;logcase("COUNTEREXAMPLE-H",genus,a,p,h);exit(0);}}}}}if(genus==G)return;
// Effective minimal generators are supplied from the parent. Deleting x preserves later ones and may create x+m.
for(int i=0;i<(int)eff.size();i++){int x=eff[i];U gg=g|(U(1)<<x);int mm=m;if(x==m)mm=m+1;while(isgap(gg,mm))mm++;
vector<int> next(eff.begin()+i+1,eff.end());int y=x+mm;bool decomp=false;for(int a=mm;a<=y/2;a++)if(!isgap(gg,a)&&!isgap(gg,y-a)){decomp=true;break;}if(!decomp && (next.empty()||next.back()<y))next.push_back(y);
// ordinary parent (deleting m): if y changes, there can be other new minimal gens x+m? old minimal range m..2m-1; child new minimal 2m and 2m+1.
if(x==m){next.clear();for(int z=x+1;z<=x+mm;z++){if(isgap(gg,z))continue;bool dec=false;for(int a=mm;a<=z/2;a++)if(!isgap(gg,a)&&!isgap(gg,z-a)){dec=true;break;}if(!dec)next.push_back(z);}}
dfs(gg,x,genus+1,mm,move(next));}}
int main(int argc,char**argv){if(argc>1)G=atoi(argv[1]);assert(G<=30);dfs(0,0,0,1,{1});for(int i=0;i<=G;i++)cout<<i<<" "<<cnt[i]<<" "<<ap[i]<<" "<<eq[i]<<" "<<high[i]<<" "<<nonuniq[i]<<"\n";}
