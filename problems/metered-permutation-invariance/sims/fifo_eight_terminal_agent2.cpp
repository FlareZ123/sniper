#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
using P=array<int,8>;
using H=array<U,9>;
int q; unsigned full; P start{},x{}; H hist{};
array<map<P,H>,9> table;
void dfs(int j,unsigned classical,unsigned active,int maxpos,U weight){
 if(j==q){assert(classical==full);hist[maxpos]+=weight;return;}
 if(j>0)for(int i=start[j-1];i<start[j];++i){active &= ~(1u<<x[i]);}
 for(int a=0;a<q;){unsigned c=full&~classical&(~0u<<a);if(!c)break;unsigned b=full&~active&(~0u<<a);assert(b);x[j]=__builtin_ctz(b);int end=min(__builtin_ctz(c),x[j]);dfs(j+1,classical|(c&-c),active|(b&-b),max(maxpos,x[j]+1),weight*(end-a+1));a=end+1;}
}
void schedules(int j,P &p){if(j==q){start=p;hist.fill(0);dfs(0,0,0,0,1);for(int l=1;l<=q;++l)hist[l]+=hist[l-1];U expected=1;for(int z=1;z<q;++z)expected*=q+1;assert(hist[q]==expected);table[q].emplace(p,hist);return;}for(int i=(j?p[j-1]:0);i<=j;++i){p[j]=i;schedules(j+1,p);}}
int main(int argc,char**argv){int maxm=argc>1?stoi(argv[1]):22;assert(maxm>=16&&maxm<=24);
 const int catalan[]={1,1,2,5,14,42,132,429,1430};
 for(q=2;q<=8;++q){full=(1u<<q)-1;P p{};schedules(0,p);assert((int)table[q].size()==catalan[q]);U pos=0,zero=0,neg=0;for(auto &[a,ha]:table[q])for(auto &[b,hb]:table[q]){bool nested=true;for(int i=0;i<q;++i)if(a[i]<b[i])nested=false;if(!nested)continue;for(int l=1;l<q;++l){if(ha[l]>hb[l])++pos;else if(ha[l]==hb[l])++zero;else ++neg;}}cout<<"Q "<<q<<" "<<table[q].size()<<" "<<pos<<" "<<zero<<" "<<neg<<"\n"<<flush;assert(!neg);}
 for(int m=16;m<=maxm;++m){U D[9][9]={};vector<U>B(m+1,0);unsigned limit=1u<<m;
 for(unsigned mask=1;mask<limit;++mask){int k=__builtin_popcount(mask);if(k<2)continue;
 if(k<=8){P a{},b{},times{};int j=0;for(unsigned v=mask;v;v&=v-1)times[j++]=__builtin_ctz(v);for(int i=0;i<k;++i){while(times[i]-times[a[i]]>6)++a[i];while(times[i]-times[b[i]]>7)++b[i];}auto&ha=table[k].at(a);auto&hb=table[k].at(b);for(int l=1;l<k;++l){assert(ha[l]>=hb[l]);D[k][l]+=ha[l]-hb[l];}}
 else {unsigned later=mask&(mask<<7);if(!later)continue;int j=__builtin_ctz(later);if(j+8>=m)continue;B[k]+=__builtin_popcount(mask&(~0u<<(j+8)));}}
 cout<<"M "<<m<<"\n";for(int k=2;k<=8;++k){cout<<"D "<<k;for(int l=1;l<k;++l)cout<<" "<<D[k][l];cout<<"\n";}cout<<"B";for(int k=9;k<=m;++k)cout<<" "<<B[k];cout<<"\n"<<flush;
 }
}
