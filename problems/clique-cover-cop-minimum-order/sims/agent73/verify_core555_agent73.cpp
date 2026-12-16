#define EXTENSION15_NO_MAIN
#include "check_extensions15.cpp"
#include <unordered_set>
#include <functional>
struct M5{array<int,5>row,col;};
vector<int> types;
bool compat(int a,int b){return (a|b)!=31 && (a&b)!=a && (a&b)!=b;}
M5 fromrows(array<int,5>r){M5 m;m.row=r;m.col.fill(0);for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(r[i]>>j&1)m.col[j]|=1<<i;return m;}
vector<int> allowed(array<int,5>a){vector<int>out;for(int t:types){bool ok=true;for(int x:a)if(!compat(t,x)){ok=false;break;}if(ok)out.push_back(t);}return out;}
uint32_t canon(const M5&m){array<int,5>p{0,1,2,3,4};uint32_t best=UINT32_MAX;do{array<int,5>cs{};for(int j=0;j<5;j++)for(int i=0;i<5;i++)cs[j]|=((m.row[p[i]]>>j)&1)<<i;sort(cs.begin(),cs.end());uint32_t key=0;for(int j=0;j<5;j++)key|=uint32_t(cs[j])<<(5*j);best=min(best,key);}while(next_permutation(p.begin(),p.end()));return best;}
M5 fromkey(uint32_t key){array<int,5>cs{};for(int j=0;j<5;j++)cs[j]=(key>>(5*j))&31;M5 t=fromrows(cs);return fromrows(t.col);}
vector<M> makegraph(const M5&A,const M5&B,const M5&C){vector<M>g(15);for(int i=0;i<15;i++)g[i]=M(31)<<(5*(i/5));for(int i=0;i<5;i++){g[i]|=M(A.row[i])<<5|M(B.row[i])<<10;g[5+i]|=M(A.col[i])|M(C.row[i])<<10;g[10+i]|=M(B.col[i])|M(C.col[i])<<5;}return g;}
int main(){for(int i=0;i<32;i++)if(popcount(unsigned(i))==2||popcount(unsigned(i))==3)types.push_back(i);unordered_set<uint32_t>keys;array<int,5>r{};uint64_t raw=0;auto start=chrono::steady_clock::now();
 function<void(int,int)>agen=[&](int i,int lo){if(i==5){auto m=fromrows(r);for(int c:m.col)if(popcount(unsigned(c))<2||popcount(unsigned(c))>3)return;raw++;keys.insert(canon(m));return;}for(int p=lo;p<(int)types.size();p++){r[i]=types[p];agen(i+1,p);}};agen(0,0);
 vector<uint32_t>sorted(keys.begin(),keys.end());sort(sorted.begin(),sorted.end());
 uint64_t bs=0,cs=0,dom=0,traps=0;
 for(uint32_t key:sorted){M5 A=fromkey(key);auto bopts=allowed(A.col),ccopts=allowed(A.row);if(bopts.empty()||ccopts.empty())continue;bool ccok[32]{};for(int v:ccopts)ccok[v]=true;array<int,5>bcol{},crow{};
  function<void(int,int)>bgen=[&](int j,int lo){
   if(j<5){for(int z=lo;z<(int)bopts.size();z++){bcol[j]=bopts[z];bgen(j+1,z);}return;}
   M5 temp=fromrows(bcol),B=fromrows(temp.col);for(int x:B.row)if(popcount(unsigned(x))<2||popcount(unsigned(x))>3)return;bs++;auto cropts=allowed(B.row);if(cropts.empty())return;
   function<void(int)>cgen=[&](int i){
    if(i==5){M5 C=fromrows(crow);for(int c:C.col)if(!ccok[c])return;cs++;auto g=makegraph(A,B,C);auto[a,b]=dominating(g);if(a>=0){verify_dom(g,a,b);dom++;return;}Cert cert;if(!trap_certificate(g,cert))throw runtime_error("missing two-turn certificate in core555");verify_trap(g,cert);traps++;return;}
    for(int x:cropts){crow[i]=x;bool possible=true;for(int j=0;j<5 && possible;j++){int partial=0;for(int ii=0;ii<=i;ii++)partial|=((crow[ii]>>j)&1)<<ii;bool any=false;for(int t:ccopts)if((t&((1<<(i+1))-1))==partial){any=true;break;}if(!any)possible=false;}if(possible)cgen(i+1);}
   };cgen(0);
  };bgen(0,0);
 }
 if(raw!=3844||sorted.size()!=62||bs!=2172||cs!=822814)throw runtime_error("census count changed");
 cout<<"{\"verdict\":\"PASS\",\"raw_A_row_multisets\":"<<raw<<",\"A_classes\":"<<sorted.size()<<",\"B_matrices\":"<<bs<<",\"finite_cases\":"<<cs<<",\"dominating_pair\":"<<dom<<",\"independently_checked_two_turn\":"<<traps<<",\"seconds\":"<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"}"<<endl;
}
