// Genus-through-30 diagnostic; tree coverage as in ap_pf_scan40.cpp.
// g++ -O3 -std=c++17 monotone_apery_scan40.cpp -o scan && ./scan 30
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using C=uint64_t;
int G=24;C counts[12]{};
inline bool isgap(U g,int x){return x<0 || (x<64 && ((g>>x)&1));}
int e_dim(U gaps,int F,int m,vector<int>& gs){int lim=F+m; __uint128_t positive=0, sum=0; for(int a=m;a<=lim;a++){if(isgap(gaps,a))continue; positive|=(__uint128_t)1<<a; if(!((sum>>a)&1))gs.push_back(a); sum|=positive<<a;}return gs.size();}
vector<int> pf(U g,int F,int m){U b=g;for(int s=m;s<=F && b;s++)if(!isgap(g,s))b&=~(g>>s);vector<int> p;while(b){int f=__builtin_ctzll(b);b&=b-1;p.push_back(f);}return p;}
void print_case(vector<int>& a,vector<int>& p,int R,int L,int C0,int A,int P){cout<<"WIDTH_FAIL A="<<A<<" P="<<P<<" gens=";for(int x:a)cout<<x<<",";cout<<" pf=";for(int x:p)cout<<x<<",";cout<<" R="<<R<<" L="<<L<<" C="<<C0<<"\n";}
void inspect(U g,int F,int genus,int m){auto p=pf(g,F,m);int t=p.size();if(t<2)return;int d=p[1]-p[0];for(int i=2;i<t;i++)if(p[i]-p[i-1]!=d)return;vector<int>a;int n=e_dim(g,F,m,a);int h=p[0]-d;
 int s=0;while(isgap(g,s)||isgap(g,s+d))s++;int l=1;while(s+l*d<=F+d&&!isgap(g,s+l*d))l++;if(s+(l-1)*d>F)l=1000;
 if(n==t+1&&m>t*d){counts[0]++;if(l<t+1)counts[1]++;}
 if(gcd(m,d)!=1)return;
 vector<int>w(m);int R=0;for(int r=0;r<m;r++){int v=r;while(isgap(g,v))v+=m;w[r]=v;}for(int i=0;i<m;i++)if((i*d-h)%m==0)R=i;int L=m-R-t-1;assert(L>=0);
 auto height=[&](int i){int z=((i*d)%m+m)%m;return (w[z]-i*d)/m;};
 int C0=height(R+1);bool mon=true;for(int i=1;i<=R;i++)if(height(i)<1||height(i)<height(i-1))mon=false;for(int i=1;i<=L;i++)if(height(-i)<1||height(-i)<height(1-i))mon=false;
 if(!mon)return;counts[2]++;if(R>t||L>t)counts[3]++;if(n==t+1){counts[4]++;if(R>t||L>t)counts[5]++;}
 bool wrap=false;for(int i=1;i<=L;i++)for(int j=i;j<=L;j++)if(i+j>m&&height(-i)+height(-j)-d==height(-(i+j-m)))wrap=true;
 if(wrap){counts[6]++;if(n==t+1)counts[7]++;int A=0,P=0,run=0,last=-1;for(int z=1;z<=L;z++){int wi=w[((-z*d)%m+m)%m];A+=find(a.begin(),a.end(),wi)!=a.end();int k=height(-z);if(k!=last){run=0;last=k;}P=max(P,++run);}if(P>A){counts[8]++;if(counts[8]<=8)print_case(a,p,R,L,C0,A,P);}if(P==A)counts[9]++;if(min(P,t)>A)counts[10]++;if(min(P,t)==A)counts[11]++;}
}
void dfs(U g,int F,int genus,int m,vector<int> eff){if(genus>=2)inspect(g,F,genus,m);if(genus==G)return;for(int i=0;i<(int)eff.size();i++){int x=eff[i];U gg=g|(U(1)<<x);int mm=m;if(x==m)mm=m+1;while(isgap(gg,mm))mm++;vector<int> next(eff.begin()+i+1,eff.end());int y=x+mm;bool decomp=false;for(int a=mm;a<=y/2;a++)if(!isgap(gg,a)&&!isgap(gg,y-a)){decomp=true;break;}if(!decomp && (next.empty()||next.back()<y))next.push_back(y);if(x==m){next.clear();for(int z=x+1;z<=x+mm;z++){if(isgap(gg,z))continue;bool dec=false;for(int a=mm;a<=z/2;a++)if(!isgap(gg,a)&&!isgap(gg,z-a)){dec=true;break;}if(!dec)next.push_back(z);}}dfs(gg,x,genus+1,mm,move(next));}}
int main(int argc,char**argv){if(argc>1)G=atoi(argv[1]);assert(G<=30);dfs(0,0,0,1,{1});const char* names[]={"equality_m_gt_talpha","short_first_run","monotone","monotone_unbalanced","monotone_equality","monotone_unbalanced_equality","negative_wrap","negative_wrap_equality","wrap_uncapped_fail","wrap_uncapped_equal","wrap_capped_fail","wrap_capped_equal"};for(int i=0;i<12;i++)cout<<names[i]<<" "<<counts[i]<<"\n";}
