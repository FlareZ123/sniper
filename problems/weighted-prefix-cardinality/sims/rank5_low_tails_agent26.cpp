#define main rank5_t1_main
#include "rank5_t1_agent26.cpp"
#undef main
#include <tuple>
int m;long long nbase=0;
W reversew(W w){W v=1;for(int i=0;i<len(w);++i)v=2*v+((w>>i)&1);return v;}
int lead(W w){int l=len(w),n=0;for(int i=l-1;i>=0&&((w>>i)&1);--i)++n;return n;}
int tail(W w){int n=0;while(w>1&&(w&1)){++n;w>>=1;}return n;}
void emit_low(const vector<W>&R){
 vector<W> V=base,U;for(W v:V)U.push_back(reversew(v));sort(V.begin(),V.end());sort(U.begin(),U.end());if(U<V)return;++nbase;
 // A slot is a trimmed core and the two exterior residues. If no marker,
 // use the actual exteriors instead, so no distinct literal shares a slot.
 int mod=m?m:100;map<tuple<W,int,int>,int> groups;
 for(W w:high)if(sp.add(base,R,w))groups[{trim(w),lead(w)%mod,tail(w)%mod}]|=1<<bc(w);
 for(W w:V)cout<<w<<' ';cout<<'0';for(auto [k,bmask]:groups){auto [core,p,q]=k;cout<<' '<<core<<':'<<p<<':'<<q<<':'<<bmask;}cout<<'\n';
}
void dfs_low(int i,const vector<W>& R){emit_low(R);for(int k=i;k<(int)low.size();++k){vector<W>S;if(sp.add(base,R,low[k],&S)){base.push_back(low[k]);dfs_low(k+1,S);base.pop_back();}}}
int main(int argc,char**argv){assert(argc==2);m=atoi(argv[1]);assert(0<=m&&m<=4);for(int a=1;a<=5;++a)for(int i=0;i<=a;++i)low.push_back(word(i,a-i));pool(5);if(m)base={(1<<(m+1))-1};dfs_low(0,{});cerr<<"m="<<m<<" bases="<<nbase<<" high="<<high.size()<<"\n";return 0;}
