// Exact classification of all-heavy 8x8 mixed arrays of row sum 13,
// pair overlap <=2 and collision cost <=288.
// Independent of SAT. C++17, no external libraries.
// The five row-mass profiles are derived in the accompanying proof.
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using LL=long long;
int bit[8][8];
int C2(int x){return x*(x-1)/2;}
struct Type{int d,e,m,p;bool operator<(const Type&t)const{return tie(d,e)<tie(t.d,t.e);}bool operator==(const Type&t)const{return d==t.d&&e==t.e;}};
struct Pat{array<unsigned char,8>x;U a,b;};
vector<Type>T;vector<vector<int>> mults;vector<int> chosen;
void cols(int first,int k,int E,int P,int D,int maxD){
 if(!k){if(E==34)mults.push_back(chosen);return;}
 for(int j=first;j<(int)T.size();j++){
  auto t=T[j];if(E+t.m>34||P+t.p>56||D+t.e>maxD)continue;
  chosen.push_back(j);cols(j,k-1,E+t.m,P+t.p,D+t.e,maxD);chosen.pop_back();
 }
}
vector<Pat> pats[8];array<int,8> r;array<int,8> typ;LL nodes=0,assigns=0,leaves=0,rootp=0;int maxDepth=0;array<array<int,8>,8> G;set<array<int,64>> canonical;int Hnow;
U pairmask(int s){U x=0;for(int i=0;i<8;i++)if(s>>i&1)for(int j=0;j<i;j++)if(s>>j&1)x|=1u<<bit[i][j];return x;}
void prep(int z,Type t){pats[z].clear();int own=1<<z;for(int p=0;p<256;p++)if((p&own)&&__builtin_popcount((unsigned)p)==t.d+1)for(int q=p;q;q=(q-1)&p)if((q&own)&&__builtin_popcount((unsigned)q)==t.e+1){Pat x{};x.a=pairmask(p);x.b=pairmask(q);for(int i=0;i<8;i++)if(i!=z)x.x[i]=((p>>i)&1)+((q>>i)&1);pats[z].push_back(x);}}
bool valid(const Pat&p,U a,U b,const array<int,8>&rem){if((p.a&b)||(p.b&a))return false;for(int i=0;i<8;i++)if(p.x[i]>rem[i])return false;return true;}
void dfs(int todo,U a,U b,array<int,8> rem,int depth){nodes++;maxDepth=max(maxDepth,depth);if(!todo){if(all_of(rem.begin(),rem.end(),[](int x){return x==0;})){leaves++;array<int,64> best;best.fill(99);array<int,8> p; iota(p.begin(),p.end(),0);do{bool ok=true;for(int i=0;i<8;i++)if(r[p[i]]!=r[i]){ok=false;break;}if(!ok)continue;array<int,64> code;for(int i=0;i<8;i++)for(int j=0;j<8;j++)code[8*i+j]=G[p[i]][p[j]];best=min(best,code);}while(next_permutation(p.begin(),p.end()));if(canonical.insert(best).second){cout<<"G "<<Hnow;for(int x:best)cout<<" "<<x;cout<<"\n"<<flush;}}return;}
 int maxsum[8]{},minsum[8]{};int best=-1,nBest=INT_MAX;vector<const Pat*> options;
 for(int z=0;z<8;z++)if(todo>>z&1){int mx[8]{},mn[8];fill(mn,mn+8,3);vector<const Pat*> vs;for(auto&p:pats[z])if(valid(p,a,b,rem)){vs.push_back(&p);for(int i=0;i<8;i++){mx[i]=max(mx[i],(int)p.x[i]);mn[i]=min(mn[i],(int)p.x[i]);}}
  if(vs.empty())return;for(int i=0;i<8;i++){maxsum[i]+=mx[i];minsum[i]+=mn[i];}if((int)vs.size()<nBest){best=z;nBest=vs.size();options=move(vs);}}
 for(int i=0;i<8;i++)if(rem[i]<minsum[i]||rem[i]>maxsum[i])return;
 for(auto pp:options){const Pat&p=*pp;
  // Initially every permutation preserving the prescribed row masses and
  // column types, and fixing the chosen column, is an automorphism. Sort
  // this column's entries within each such class to keep an orbit rep.
  if(depth==0){bool ok=true;for(int i=0;i<8;i++)if(i!=best)for(int j=i+1;j<8;j++)if(j!=best&&r[i]==r[j]&&typ[i]==typ[j]&&p.x[i]<p.x[j])ok=false;if(!ok)continue;rootp++;}
  auto next=rem;for(int i=0;i<8;i++){next[i]-=p.x[i];G[i][best]=i==best?13-r[i]:p.x[i];}dfs(todo^(1<<best),a|p.a,b|p.b|(a&p.a),next,depth+1);
 }
}
int main(){int k=0;for(int i=0;i<8;i++)for(int j=0;j<i;j++)bit[i][j]=bit[j][i]=k++;for(int d=0;d<=7;d++)for(int e=0;e<=d;e++)T.push_back({d,e,d+e,C2(d+1)+C2(e+1)});
 vector<array<int,8>> R={{{4,4,4,4,4,4,5,5}},{{3,4,4,4,4,5,5,5}},{{4,4,4,4,4,4,4,6}},{{3,3,4,4,5,5,5,5}},{{3,4,4,4,4,4,5,6}}};for(int c=0;c<(int)R.size();c++){r=R[c];int H=0;for(int x:r)H+=C2(13-x);Hnow=H;int maxD=288-H;mults.clear();cols(0,8,0,0,0,maxD);LL n0=nodes,a0=assigns,p0=rootp,l0=leaves,s0=canonical.size();cerr<<"profile "<<c<<" heavy "<<H<<" maxD "<<maxD<<" column multisets "<<mults.size()<<"\n";
  for(auto ts:mults){do{bool ok=true;for(int i=1;i<8;i++)if(r[i]==r[i-1]&&ts[i]<ts[i-1])ok=false;if(!ok)continue;assigns++;copy(ts.begin(),ts.end(),typ.begin());for(int z=0;z<8;z++)prep(z,T[typ[z]]);dfs(255,0,0,r,0);}while(next_permutation(ts.begin(),ts.end()));}
  cout<<"profile "<<c<<" assignments "<<assigns-a0<<" root patterns "<<rootp-p0<<" nodes "<<nodes-n0<<" leaves "<<leaves-l0<<" canonical "<<canonical.size()-s0<<"\n"<<flush;
 }
 cout<<"ALL DONE assignments="<<assigns<<" nodes="<<nodes<<" maxdepth="<<maxDepth<<" leaves="<<leaves<<" canonical="<<canonical.size()<<"\n";
 const array<int,64> expected={9,0,0,0,0,0,2,2,0,9,0,0,0,2,0,2,0,2,9,0,0,0,2,0,1,1,0,9,0,1,1,0,2,2,0,0,9,0,0,0,2,0,2,0,0,9,0,0,0,0,0,0,2,2,9,0,0,0,2,2,2,0,0,7};
 if(canonical.size()!=1||*canonical.begin()!=expected)return 1;
 int J=0;for(int i=0;i<8;i++){int mass=0;for(int j=0;j<8;j++){int x=expected[8*i+j];J+=C2(x);mass+=x;if(i!=j&&x>2)return 2;}if(mass!=13||expected[9*i]<3)return 3;for(int k=0;k<i;k++){int ov=0;for(int j=0;j<8;j++)ov+=min(expected[8*i+j],expected[8*k+j]);if(ov>2)return 4;}}if(J!=288)return 5;cout<<"PASS sharp cost 288, one orbit\n";
}
