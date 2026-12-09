#define main prior_basis_main
#include "basis11.cpp"
#undef main
#include <sstream>
#include <chrono>
struct Cap{vector<int> indices; int limit; int used=0;};
// Compute every affine virtual group of g whose hull meets a fixed linear subspace U.
// A group is represented by its subset of basis directions (repeated copies never help).
int maxGroups(const V&mu, const vector<int>&masks, int q) {
 int n=mu[0]+mu[1]+mu[2]+mu[3], cap=n-q;
 int dp[625][12];for(auto& x:dp)for(int &y:x)y=-100;dp[0][0]=0;
 for(int code=0;code<625;code++) {V c=vs[code];bool ok=true;for(int j=0;j<4;j++)if(c[j]>mu[j])ok=false;if(!ok)continue;
 for(int ex=0;ex<=cap;ex++)if(dp[code][ex]>=0)for(int mask:masks){int next=code,ext=__builtin_popcount((unsigned)mask)-1;bool yes=ex+ext<=cap;for(int j=0;j<4;j++)if(mask>>j&1){if(c[j]==mu[j])yes=false;next+=unit[j];}if(yes)dp[next][ex+ext]=max(dp[next][ex+ext],dp[code][ex]+1);}}
 int best=0;for(auto&x:dp)for(int y:x)best=max(best,y);return min(best,q);
}
struct Sub {int dim; vector<int> points; vector<int> masks;};
vector<Sub> subs;
void init(){for(int n=0;n<N;n++){int a=n;for(int i=0;i<4;i++){vs[n][i]=a%5;a/=5;}int d=0;for(int x:vs[n])d+=x;pos[d][n]=mons[d].size();mons[d].push_back(n);}for(int a=0;a<N;a++)for(int b=0;b<N;b++)dotp[a][b]=dot(vs[a],vs[b]);for(int i=1;i<N;i++)if(norm(vs[i])==i)fs.push_back(i);for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)submul[a][b][c]=(b+25-a*c)%5;for(int d=0;d<16;d++)for(int i=0;i<(int)mons[d].size();i++)for(int j=0;j<4;j++){int n=mons[d][i];nxt[d][i][j]=vs[n][j]==4?-1:pos[d+1][n+unit[j]];}
 set<vector<int>> seen;for(int f:fs)subs.push_back({1,{f},{}});for(int i=0;i<156;i++)for(int j=0;j<i;j++){Span S;S.add(vs[fs[i]]);S.add(vs[fs[j]]);vector<int> ps;for(int a:fs)if(S.has(vs[a]))ps.push_back(a);if(seen.insert(ps).second)subs.push_back({2,ps,{}});}for(int f:fs){vector<int>ps;for(int a:fs)if(dotp[f][a]==0)ps.push_back(a);subs.push_back({3,ps,{}});}assert(subs.size()==156+806+156);
 for(auto&s:subs){set<int> ms;for(int a:s.points)if(dotp[156][a]){int mask=0;for(int j=0;j<4;j++)if(vs[a][j])mask|=1<<j;ms.insert(mask);}s.masks.assign(ms.begin(),ms.end());}
}
uint64_t nodes=0;vector<int> found;int minNZ=0;
bool dfs(const vector<int>&D,const vector<vector<int>>&inc,vector<Cap>&caps,const Basis&B,const vector<int>&candidates,int d,vector<int>&path){
 nodes++;int nz=0;for(int v:path)nz+=!!dotp[156][v];if(nz+16-d<minNZ)return false;if(d==16){found=path;return nz>=minNZ;}if(nz<minNZ&&(candidates.empty()||!dotp[156][D[candidates[0]]]))return false;vector<int> poss;vector<Basis> children;
 for(int i:candidates){if(nz<minNZ&&!dotp[156][D[i]])continue;bool ok=true;for(int k:inc[i])if(caps[k].used>=caps[k].limit){ok=false;break;}if(!ok)continue;Basis C=append(B,d,{D[i]});if(!C.ok)continue;poss.push_back(i);children.push_back(move(C));}
 for(int z=0;z<(int)poss.size();z++){int i=poss[z];for(int k:inc[i])caps[k].used++;path.push_back(D[i]);vector<int> suffix(poss.begin()+z,poss.end());if(dfs(D,inc,caps,children[z],suffix,d+1,path))return true;path.pop_back();for(int k:inc[i])caps[k].used--;}return false;
}
vector<int> canonical(V mu,vector<int>a){vector<int> best=a;sort(best.begin(),best.end());vector<int> p={0,1,2,3};do{bool ok=true;for(int i=0;i<4;i++)if(mu[i]!=mu[p[i]])ok=false;if(!ok)continue;vector<int>b;for(int v:a){V w;for(int i=0;i<4;i++)w[i]=vs[v][p[i]];b.push_back(enc(w));}sort(b.begin(),b.end());best=min(best,b);}while(next_permutation(p.begin(),p.end()));return best;}

vector<P> solve(const Basis&B){if(!B.ok)return {};vector<int>free;for(int i=0;i<B.n;i++)if(B.piv[i].empty())free.push_back(i);assert(free.size()<=2);int cnt=1;for(int i:free)cnt*=5;vector<P> out;for(int k=0;k<cnt;k++){P x(B.n);int t=k;for(int i:free){x[i]=t%5;t/=5;}for(int i=B.n-1;i>=0;i--)if(!B.piv[i].empty()){int z=B.piv[i].back();for(int j=i+1;j<B.n;j++)z-=B.piv[i][j]*x[j];x[i]=(z%5+5)%5;}out.push_back(x);}return out;}
P recover(const Basis&Pb,const P&x,int d){P p(mons[d].size()+1);int k=0;for(auto&r:Pb.piv)if(!r.empty()){for(int j=0;j<(int)mons[d].size();j++)p[j]=(p[j]+x[k]*r[j])%5;k++;}return p;}
int pairing(const P&p,int d,const P&q){int z=0;for(int i=0;i<(int)mons[d].size();i++)z+=p[i]*q[pos[16-d][624-mons[d][i]]];return z%5;}

Basis row(V mu,vector<int>a){Basis b5=monom(mu,5),b6=monom(mu,6);Basis B=append(b6,6,{a[0],a[1]});assert(B.merge(append(b6,6,{a[0],a[2]})));assert(B.merge(append(b6,6,{a[1],a[2]})));assert(B.merge(append(b5,5,a)));return B;}
bool search(V mu,const vector<int>&anchors,const vector<int>&D,const vector<int>&g5,const vector<int>&g6,const Basis&B,int mn){
 vector<Cap>caps;vector<vector<int>>inc(D.size());for(int k=0;k<(int)subs.size();k++){auto&s=subs[k];int c=0;for(int v:anchors)c+=binary_search(s.points.begin(),s.points.end(),norm(vs[v]));int limit=min(4*s.dim-g5[k]-c,4*s.dim-g6[k]-min(c,2));if(limit<0)return false;if(limit>=8)continue;vector<int> inds;for(int i=0;i<(int)D.size();i++)if(binary_search(s.points.begin(),s.points.end(),D[i]))inds.push_back(i);if(inds.empty())continue;int j=caps.size();caps.push_back({inds,limit,0});for(int i:inds)inc[i].push_back(j);}
 nodes=0;minNZ=mn;vector<int>path,cand;for(int i=0;i<(int)D.size();i++)cand.push_back(i);return dfs(D,inc,caps,B,cand,8,path);
}
int crossCheck(V mu,const Basis&B,const Basis&Pb){Basis b6=monom(mu,6);int count=0;for(int f:fs)if(dotp[156][f]){auto X=append(B,8,{f});if(!X.ok)continue;auto Y=restrictQ(X,Pb,9);if(!Y.ok)continue;for(auto& x:solve(Y)){count++;P q=mul(recover(Pb,x,7),7,f);for(int y:fs)if(!dotp[156][y]){Basis Z(4);for(auto&r:b6.piv)if(!r.empty()){P nr(5);P w=mul(r,6,y);for(int j=0;j<4;j++)nr[j]=pairing(mul(w,7,unit[j]),8,q);nr[4]=1;if(!Z.add(nr))break;}assert(!Z.ok);}}}return count;}
int main(int argc,char**argv){init();ifstream in("basis11_dirs.txt");assert(in);Span K;for(int f:fs)if(!dotp[156][f])K.add(vs[f]);assert(K.r==3);Basis P7=spanprod(K,7),P8=spanprod(K,8);assert(P7.rank==18);string line;V prev={};vector<int>g5,g6;int tested=0,bad=0,totalQ=0;int lo=argc>1?stoi(argv[1]):0,hi=argc>2?stoi(argv[2]):457,index=0;
 while(getline(in,line)){if(index++<lo)continue;if(index>hi)break;istringstream ss(line);string p,a,z;ss>>p>>a;V mu;for(int j=0;j<4;j++)mu[j]=p[j]-'0';replace(a.begin(),a.end(),',',' ');istringstream at(a);vector<int>anchors(3);for(int&v:anchors)at>>v;vector<int>sorted=anchors;sort(sorted.begin(),sorted.end());if(sorted!=canonical(mu,anchors))continue;while(ss>>z){};z=z.substr(5);replace(z.begin(),z.end(),',',' ');istringstream st(z);vector<int>D;int f;while(st>>f)D.push_back(f);assert(!D.empty());
 if(mu!=prev){g5.clear();g6.clear();for(auto&s:subs){g5.push_back(maxGroups(mu,s.masks,5));g6.push_back(maxGroups(mu,s.masks,6));}prev=mu;}Basis B=row(mu,anchors);tested++;
 if(!search(mu,anchors,D,g5,g6,B,0)){bad++;continue;}
 // Every remaining product has exactly one factor outside K.
 assert(!restrictQ(B,P8,8).ok);stable_sort(D.begin(),D.end(),[](int a,int b){return !!dotp[156][a]>!!dotp[156][b];});assert(!search(mu,anchors,D,g5,g6,B,2));int nq=crossCheck(mu,B,P7);assert(nq>0);totalQ+=nq;
 cout<<index-1<<" "<<p<<" Q="<<nq<<" cross excluded\n";cout.flush();}
 cerr<<"DONE tested="<<tested<<" factor-excluded="<<bad<<" cross-excluded="<<tested-bad<<" Q="<<totalQ<<"\n";
 if(lo==0&&hi==457){assert(tested==193&&bad==134&&totalQ==543);}return 0;
}
