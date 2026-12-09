// Stage 3: exact compatibility of all twelve directional profile-class tuples with planar slice histograms.
#include <bits/stdc++.h>
using namespace std;constexpr int C=31,N=8;
using H=array<uint8_t,C>;using F=array<int,N>;using Bits=vector<uint64_t>;
vector<H> hist[2];Bits masks[2][C][13];
vector<vector<F>> families;vector<F> fs;
int typ[N],pivot;vector<int> by[C];int counts[C];array<H,N> cur{};
uint64_t nodes=0,leaves=0,solutions=0;vector<int> selected;
vector<pair<int,int>> groups; // class,count
using State=array<Bits,N>;
bool addrow(int j,State& S){for(int i=0;i<N;i++)if(i!=pivot){int c=fs[j][i],k=++cur[i][c];bool ok=false;auto &m=masks[typ[i]][c][k];for(int w=0;w<(int)m.size();w++){S[i][w]&=m[w];ok|=(S[i][w]!=0);}if(!ok){for(int h=0;h<=i;h++)if(h!=pivot)--cur[h][fs[j][h]];return false;}}return true;}
void poprow(int j){for(int i=0;i<N;i++)if(i!=pivot)--cur[i][fs[j][i]];}
void dfs(int g,int rem,int start,const State& S){nodes++;if(g==(int)groups.size()){leaves++;solutions++;cerr<<"SOLUTION";for(int j:selected)cerr<<" "<<j;cerr<<"\n";return;}
 if(!rem){if(g+1==(int)groups.size())dfs(g+1,0,0,S);else dfs(g+1,groups[g+1].second,0,S);return;}
 auto &a=by[groups[g].first];for(int q=start;q<(int)a.size();q++){int j=a[q];State T=S;if(addrow(j,T)){selected.push_back(j);dfs(g,rem-1,q,T);selected.pop_back();poprow(j);}}
}
int main(){for(int b=0;b<2;b++){ifstream in(string("planar_type")+char('A'+b)+".tsv");int n;while(in>>n){H h{};h[0]=n;for(int j=1;j<C;j++){in>>n;h[j]=n;}hist[b].push_back(h);}for(int c=0;c<C;c++)for(int k=0;k<=12;k++){auto &m=masks[b][c][k];m.resize((hist[b].size()+63)/64);for(int h=0;h<(int)hist[b].size();h++)if(hist[b][h][c]>=k)m[h/64]|=1ull<<(h%64);}}
 ifstream in("classes88.log");string l;while(getline(in,l))if(l.find("CLASSES ")==0){int k=stoi(l.substr(8));vector<F> ff(k);for(auto &a:ff){getline(in,l);istringstream s(l);for(int &x:a)s>>x;}families.push_back(ff);}
 assert(families.size()==2&&hist[0].size()==3444&&hist[1].size()==241);for(auto&f:families)assert(f.size()==43);for(int r=0;r<2;r++){fs=families[r];for(int i=0;i<N;i++){typ[i]=(i==2||i==5||(r==1&&i==3));set<int> a;for(auto f:fs)a.insert(f[i]);set<int> b;for(auto f:fs)b.insert(f[typ[i]?2:0]);assert(a==b);}pivot=2;for(int c=0;c<C;c++)by[c].clear();for(int j=0;j<(int)fs.size();j++)by[fs[j][pivot]].push_back(j);nodes=leaves=solutions=0;int tested=0;
 for(auto h:hist[typ[pivot]]){groups.clear();for(int c=0;c<C;c++)if(h[c])groups.push_back({c,h[c]});sort(groups.begin(),groups.end(),[](auto a,auto b){auto count=[](int n,int k){uint64_t c=1;for(int i=1;i<=k;i++)c=c*(n+i-1)/i;return c;};return count(by[a.first].size(),a.second)<count(by[b.first].size(),b.second);});State S;for(int i=0;i<N;i++)if(i!=pivot)S[i]=masks[typ[i]][0][0];dfs(0,groups[0].second,0,S);tested++;}
 cout<<"orbit "<<r<<" tested="<<tested<<" nodes="<<nodes<<" solutions="<<solutions<<"\n";assert(tested==241&&solutions==0);
 }
}
