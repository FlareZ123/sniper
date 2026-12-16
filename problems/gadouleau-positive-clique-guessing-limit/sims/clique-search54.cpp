// Exact compatibility-clique search. See the accompanying proof of pruning.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
struct Bits{
 vector<U> b;
 Bits(int n=0):b((n+63)/64){}
 bool any()const{for(U x:b)if(x)return true;return false;}
 void set(int i){b[i/64]|=1ull<<(i%64);}
 void del(int i){b[i/64]&=~(1ull<<(i%64));}
 int first()const{for(int j=0;j<(int)b.size();++j)if(b[j])return 64*j+__builtin_ctzll(b[j]);return -1;}
 Bits meet(const Bits &o)const{Bits r=*this;for(int j=0;j<(int)b.size();++j)r.b[j]&=o.b[j];return r;}
 void subtract(const Bits &o){for(int j=0;j<(int)b.size();++j)b[j]&=~o.b[j];}
};
int s,n,N,best;long long nodes=0;vector<vector<int>> word;vector<Bits> adj;vector<int> st,sol;
void color(Bits p,vector<int>&order,vector<int>&bounds){int c=0;while(p.any()){++c;Bits q=p;while(q.any()){int v=q.first();order.push_back(v);bounds.push_back(c);p.del(v);q.del(v);q.subtract(adj[v]);}}}
void dfs(Bits p){++nodes;vector<int> order,bd;color(p,order,bd);for(int i=(int)order.size()-1;i>=0;--i){if((int)st.size()+bd[i]<=best)return;int v=order[i];st.push_back(v);if((int)st.size()>best){best=st.size();sol=st;cerr<<"best "<<best<<" nodes "<<nodes<<endl;}Bits q=p.meet(adj[v]);if(q.any())dfs(q);st.pop_back();p.del(v);}}
int main(int argc,char**argv){
 if(argc<2){cerr<<"usage: clique-search54 alphabet [dimension]"<<endl;return 1;}
 s=atoi(argv[1]);n=argc>2?atoi(argv[2]):5;if(s<2||n<1)return 1;
 N=1;for(int i=0;i<n;++i){if(N>100000/s){cerr<<"instance too large"<<endl;return 1;}N*=s;}
 word.resize(N,vector<int>(n));for(int i=0;i<N;++i){int t=i;for(int j=0;j<n;++j){word[i][j]=t%s;t/=s;}}
 adj.assign(N,Bits(N));for(int i=0;i<N;++i)for(int j=0;j<i;++j){int up=0,dn=0;for(int k=0;k<n;++k){up+=word[i][k]>word[j][k];dn+=word[i][k]<word[j][k];}if(up!=1&&dn!=1){adj[i].set(j);adj[j].set(i);}}
 best=1;for(int k=0;k<n/2;++k)best*=s; // repeated-pair lower bound
 Bits p(N);for(int i=0;i<N;++i)p.set(i);dfs(p);
 cout<<"s="<<s<<" n="<<n<<" optimum="<<best<<" nodes="<<nodes<<endl;
 for(int i:sol){for(int a:word[i])cout<<a<<' ';cout<<'\n';}
}
