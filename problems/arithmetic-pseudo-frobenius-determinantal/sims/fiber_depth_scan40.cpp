// g++ -O3 -std=c++17 fiber_depth_scan40.cpp -o fibers && ./fibers 30
// Counts: AP with b in H, equality, constant, constant equality,
// constant small-m, constant small-m equality, nonconstant,
// nonconstant equality, small-m, small-m equality, nonconstant equality h>0.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using C=uint64_t;
int G=30; C counts[12]{};
inline bool isgap(U g,int x){return x<0 || (x<64 && ((g>>x)&1));}
int e_dim(U gaps,int F,int m,vector<int>& gs){int lim=F+m; __uint128_t positive=0, sum=0; for(int a=m;a<=lim;a++){if(isgap(gaps,a))continue; positive|=(__uint128_t)1<<a; if(!((sum>>a)&1))gs.push_back(a); sum|=positive<<a;}return gs.size();}
vector<int> pf(U g,int F,int m){U b=g;for(int s=m;s<=F && b;s++)if(!isgap(g,s))b&=~(g>>s);vector<int> p;while(b){int f=__builtin_ctzll(b);b&=b-1;p.push_back(f);}return p;}
void print_case(const char* type,vector<int>& a,vector<int>& p){cout<<type<<" gens=";for(int x:a)cout<<x<<",";cout<<" pf=";for(int x:p)cout<<x<<",";cout<<"\n";}
void inspect(U g,int F,int genus,int m){auto pfv=pf(g,F,m);int t=pfv.size();if(t<2)return;int d=pfv[1]-pfv[0];for(int i=2;i<t;i++)if(pfv[i]-pfv[i-1]!=d)return;int q=t+1,b=q*d,h=pfv[0]-d;if(isgap(g,b))return;vector<int>a;int n=e_dim(g,F,m,a);counts[0]++;if(n==q)counts[1]++;vector<int> u(d),pp(d);bool constant=true;for(int r=0;r<d;r++){int x=r;while(isgap(g,x))x+=d;u[r]=x;int p=0;while(isgap(g,x+p*b+d))p++;pp[r]=p;for(int z=x;z<=F+b;z+=d){bool pred=(z>=x+p*b)||((z-x)%b==0);if(pred==isgap(g,z)){cerr<<"profile FAIL"<<endl;exit(1);}}if(r&&p!=pp[0])constant=false;}int rstar=h%d;for(int r=0;r<d;r++){int s=(rstar-r+d)%d;if(pp[r]!=pp[s]||u[r]+u[s]+pp[r]*b!=h+b){cerr<<"reflection FAIL"<<endl;exit(1);}}if(constant){counts[2]++;if(n==q)counts[3]++;if(m<=t*d){counts[4]++;if(n==q)counts[5]++;}}else {counts[6]++;if(n==q){counts[7]++;if(h>0){counts[10]++;if(counts[10]<=20){print_case("NONCONST_EQ",a,pfv);for(int k:pp)cout<<k<<",";cout<<endl;}}}}if(m<=t*d)counts[8]++;if(n==q&&m<=t*d)counts[9]++;
}
void dfs(U g,int F,int genus,int m,vector<int> eff){if(genus>=2)inspect(g,F,genus,m);if(genus==G)return;for(int i=0;i<(int)eff.size();i++){int x=eff[i];U gg=g|(U(1)<<x);int mm=m;if(x==m)mm=m+1;while(isgap(gg,mm))mm++;vector<int> next(eff.begin()+i+1,eff.end());int y=x+mm;bool decomp=false;for(int a=mm;a<=y/2;a++)if(!isgap(gg,a)&&!isgap(gg,y-a)){decomp=true;break;}if(!decomp && (next.empty()||next.back()<y))next.push_back(y);if(x==m){next.clear();for(int z=x+1;z<=x+mm;z++){if(isgap(gg,z))continue;bool dec=false;for(int a=mm;a<=z/2;a++)if(!isgap(gg,a)&&!isgap(gg,z-a)){dec=true;break;}if(!dec)next.push_back(z);}}dfs(gg,x,genus+1,mm,move(next));}}
int main(int argc,char**argv){if(argc>1)G=atoi(argv[1]);assert(G<=30);dfs(0,0,0,1,{1});for(int i=0;i<12;i++)cout<<"COUNT "<<i<<" "<<counts[i]<<"\n";}
