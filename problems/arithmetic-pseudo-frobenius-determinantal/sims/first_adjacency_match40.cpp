// g++ -O3 -std=c++17 first_adjacency_match40.cpp -o facet && ./facet 30
// Counts: AP, I-minimal degrees, failed matching, failed equality,
// no successful I-minimal degree, same at equality,
// least I-minimal degree failure, same at equality,
// greatest I-minimal degree failure, same at equality, equality AP.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using C=uint64_t;
int G=30; C counts[12]{};
inline bool isgap(U g,int x){return x<0 || (x<64 && ((g>>x)&1));}
int e_dim(U gaps,int F,int m,vector<int>& gs){int lim=F+m; __uint128_t positive=0, sum=0; for(int a=m;a<=lim;a++){if(isgap(gaps,a))continue; positive|=(__uint128_t)1<<a; if(!((sum>>a)&1))gs.push_back(a); sum|=positive<<a;}return gs.size();}
vector<int> pf(U g,int F,int m){U b=g;for(int s=m;s<=F && b;s++)if(!isgap(g,s))b&=~(g>>s);vector<int> p;while(b){int f=__builtin_ctzll(b);b&=b-1;p.push_back(f);}return p;}
void print_case(const char* type,vector<int>& a,vector<int>& p){cout<<type<<" gens=";for(int x:a)cout<<x<<",";cout<<" pf=";for(int x:p)cout<<x<<",";cout<<"\n";}
void inspect(U g,int F,int genus,int m){auto p=pf(g,F,m);int t=p.size();if(t<2)return;int d=p[1]-p[0];for(int i=2;i<t;i++)if(p[i]-p[i-1]!=d)return;vector<int>a;int n=e_dim(g,F,m,a);int h=p[0]-d;
counts[0]++;int goodI=0,minI_ok=0,maxI_ok=0,allI=0;for(int e=m;e<=F+m;e++){if(isgap(g,e)||isgap(g,e+d))continue;bool minI=true;for(int x:a)if(!isgap(g,e-x)&&!isgap(g,e+d-x)){minI=false;break;}if(!minI)continue;counts[1]++;vector<pair<int,int>> labels;for(int x:a){int first=-1,last=-1;for(int r=0;r<=t;r++)if(!isgap(g,h-e+x+r*d)){if(first<0)first=r;last=r;}if(first<0){cerr<<"BAD"<<endl;exit(1);}labels.push_back({first,last});}sort(labels.begin(),labels.end(),[](auto a,auto b){return a.second<b.second;});int used=0;for(auto [l,r]:labels){for(int j=l;j<=r;j++){if(!(used>>j&1)){used|=1<<j;break;}}}bool good=__builtin_popcount(used)==t+1;goodI+=good;if(!allI)minI_ok=good;allI++;maxI_ok=good;if(!good){counts[2]++;if(n==t+1)counts[3]++;}}
if(!goodI){counts[4]++;if(n==t+1)counts[5]++;if(counts[4]<=15)print_case("NO_MATCH",a,p);}if(!minI_ok){counts[6]++;if(n==t+1)counts[7]++;}if(!maxI_ok){counts[8]++;if(n==t+1)counts[9]++;}if(n==t+1)counts[10]++;
}
void dfs(U g,int F,int genus,int m,vector<int> eff){if(genus>=2)inspect(g,F,genus,m);if(genus==G)return;for(int i=0;i<(int)eff.size();i++){int x=eff[i];U gg=g|(U(1)<<x);int mm=m;if(x==m)mm=m+1;while(isgap(gg,mm))mm++;vector<int> next(eff.begin()+i+1,eff.end());int y=x+mm;bool decomp=false;for(int a=mm;a<=y/2;a++)if(!isgap(gg,a)&&!isgap(gg,y-a)){decomp=true;break;}if(!decomp && (next.empty()||next.back()<y))next.push_back(y);if(x==m){next.clear();for(int z=x+1;z<=x+mm;z++){if(isgap(gg,z))continue;bool dec=false;for(int a=mm;a<=z/2;a++)if(!isgap(gg,a)&&!isgap(gg,z-a)){dec=true;break;}if(!dec)next.push_back(z);}}dfs(gg,x,genus+1,mm,move(next));}}
int main(int argc,char**argv){if(argc>1)G=atoi(argv[1]);assert(G<=30);dfs(0,0,0,1,{1});for(int i=0;i<12;i++)cout<<"COUNT "<<i<<" "<<counts[i]<<"\n";}
