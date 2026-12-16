#define main orig_main
#include "projective7.cpp"
#undef main
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
for(int h:{6,7}){set<Mask> seen;int id=0;long long np=0;for(Mask B=0;B<1<<17;B++)if(__builtin_popcount(B)==h&&!seen.count(B)){
 for(int a=1;a<17;a++)for(int b=0;b<17;b++){Mask m=0;for(int x=0;x<17;x++)if(B>>x&1)m|=1u<<md(a*x+b);seen.insert(m);}
 ++id;Mask A=B;Vec W{};vector<int>E;for(int x=0;x<17;x++)if(!(B>>x&1)){E.push_back(x);W[x]=1;for(int t=0;t<17;t++)if(B>>t&1)W[x]=md(W[x]*(x-t));}auto G=graphs(A,-1);int n=0;cout<<h<<" "<<B;for(auto g:G){bool ok=true;for(int j=1;j<=4&&ok;j++)for(int k=0;k<=4-j&&ok;k++){int s=0;for(int x:E)s+=W[x]*ipow(g.z[x],j)*ipow(x,k);if(s%17)ok=false;}if(ok){n++;cout<<" ";for(int x:E)cout<<char('a'+g.z[x]);}}
 cout<<"\n";if(n>1)cerr<<"special "<<h<<" "<<B<<" "<<n<<"\n";np+=n;
 }cerr<<"h "<<h<<" orbits "<<id<<" profiles "<<np<<"\n";}}
