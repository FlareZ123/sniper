#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using L=uint64_t;
int av(U a,int x){int z=0;while(x){int i=__builtin_ctz(x);x&=x-1;z^=a>>(5*i)&31;}return z;}
int rk(U a){int p[5]={},r=0;for(int i=0;i<4;i++){int x=a>>(5*i)&31;while(x){int j=31-__builtin_clz(x);if(p[j])x^=p[j];else{p[j]=x;r++;break;}}}return r;}
U carrier(U a){U s=0;for(int i=0;i<16;i++)s|=1u<<av(a,i);return s;}
int gf4(int a,int b){int x=0;for(int i=0;i<2;i++)if(b>>i&1)x^=a<<i;if(x&4)x^=7;return x;}
vector<U> maps(U E,int k){vector<U> v;for(int a=1;a<32;a++)if(E>>a&1)for(int b=1;b<32;b++)if(b!=a&&(E>>b&1)){U m=0;for(int i=0;i<4;i++){int x=(1<<i)&3,y=(1<<i)>>2;int z=k==4?x:y^gf4(k,x);m|=((z&1?a:0)^(z&2?b:0))<<(5*i);}assert(rk(m)==2&&carrier(m)==E);v.push_back(m);}assert(v.size()==6);return v;}
vector<U> span(vector<U> a){vector<U>s{0};for(U v:a)if(find(s.begin(),s.end(),v)==s.end()){int n=s.size();for(int i=0;i<n;i++)s.push_back(s[i]^v);}sort(s.begin(),s.end());return s;}
L extok=0,nexts=0,hyper=0;map<int,L> eqhist;set<vector<U>> uniq,Rs;
void extend(int A,int B,const vector<U>& s){
 U basis[20]={},piv=0;int r=0;
 for(int p=1;p<16;p++){U im=0;for(U w:s)im|=1u<<av(w,p);assert(__builtin_popcount(im)==16);int l=0;for(int a=1;a<32;a++){bool orth=1;for(int j=0;j<32;j++)if(im>>j&1)orth&=!(__builtin_parity(a&j));if(orth){assert(!l);l=a;}}assert(l);U eq=1u<<20;for(int i=0;i<4;i++)if(p>>i&1)eq|=U(l)<<(5*i);for(int k=19;k>=0;k--)if(eq>>k&1){if(basis[k])eq^=basis[k];else{basis[k]=eq;piv|=1u<<k;r++;eq=0;break;}}if(eq)return;}
 extok++;eqhist[r]++;
 U free=(~piv)&((1u<<20)-1);vector<U> sols{0};while(free){int j=__builtin_ctz(free);free&=free-1;int n=sols.size();for(int i=0;i<n;i++)sols.push_back(sols[i]^(1u<<j));}
 for(U w:sols){for(int j=0;j<20;j++)if(basis[j]){int e=__builtin_parity(basis[j]&w)^((basis[j]>>20)&1);w|=U(e)<<j;}assert(rk(w)==4);
  U mn=w;for(U v:s)mn=min(mn,w^v);if(w!=mn)continue;nexts++;vector<U> R=s;for(U v:s)R.push_back(w^v);sort(R.begin(),R.end());assert(R.size()==64);int n2=0,n4=0;for(U v:R){n2+=rk(v)==2;n4+=rk(v)==4;}assert(n2==5&&n4==58);
  bool ok=1;for(int q=1;q<32;q++){unsigned im=0;for(U v:R){int y=0;for(int i=0;i<4;i++)y|=__builtin_parity(q&(v>>(5*i)&31))<<i;im|=1u<<y;}if(im!=65535){ok=0;break;}}
  if(ok){hyper++;assert(Rs.insert(R).second);cout<<A<<" "<<B;for(U v:R)cout<<" "<<v;cout<<"\n";}
 }
}
int main(int argc,char**argv){assert(argc==2);ifstream f(argv[1]);assert(f);int tag,A,B,os,g,d,sets=0;L total=0,passed=0;int types=0,rows=0;while(f>>tag>>A>>B>>os>>g>>d){rows++;vector<U> all(g);for(auto& x:all)f>>x;if(d<5)continue;types++;int sets0=sets;L pass0=passed;for(int mask=0;mask<(1<<g);mask++)if(__builtin_popcount((unsigned)mask)==5){vector<U>E;for(int i=0;i<g;i++)if(mask>>i&1)E.push_back(all[i]);bool ok=1;for(int i=0;i<5;i++)for(int j=0;j<i;j++)ok&=(E[i]&E[j])==1;if(!ok)continue;sets++;array<vector<U>,5> mm;for(int i=0;i<5;i++)mm[i]=maps(E[i],i);vector<U> ss(5);for(int a=0;a<7776;a++){int z=a;for(int i=0;i<5;i++){ss[i]=mm[i][z%6];z/=6;}total++;auto s=span(ss);int n2=0;bool bad=0;for(U x:s)if(x){int r=rk(x);if(r==1||r==3||(r==2&&find(ss.begin(),ss.end(),x)==ss.end())){bad=1;break;}n2+=r==2;}if(bad)continue;assert(n2==5&&s.size()==32);passed++;assert(uniq.insert(s).second);extend(A,B,s);}}cerr<<"top "<<tag<<" "<<B<<" sets "<<sets-sets0<<" pass "<<passed-pass0<<"\n";}
 cerr<<"types "<<types<<" sets "<<sets<<" trials "<<total<<" passed "<<passed<<" consistent "<<extok<<" eq ranks";for(auto [k,v]:eqhist)cerr<<" "<<k<<":"<<v;cerr<<" extensions "<<nexts<<" hyperplane-full "<<hyper<<"\n";
 assert(rows==390&&types==7&&sets==126&&total==979776&&passed==41241&&extok==22935&&eqhist[14]==10968&&eqhist[15]==11967&&nexts==33903&&hyper==33903);}
