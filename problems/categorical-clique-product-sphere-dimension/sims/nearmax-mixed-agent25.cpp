// Exhaustive near-maximal product quotient generator, binary base with mixed alphabet axes.
// Output edges/relations for the graph-and-rectangles chain model.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint64_t;
struct Edge{int a,b;};
int q,n,m,j; vector<int> sizes; Mask all; vector<Edge> edges; vector<Mask> nbr; vector<vector<int>> nextEdge; vector<vector<int>> id;
struct EData { int row,col; string key; string rp,cp; }; vector<EData> edata; unordered_map<string,int> eid; map<Mask,int> rows,cols;
string key(const vector<int>& e){string s; for(int x:e){assert(x<65536); s+=char(x&255);s+=char(x>>8);}return s;}
int node(map<Mask,int>& t,Mask mask){ auto it=t.find(mask);if(it!=t.end())return it->second;int k=t.size()+1;t[mask]=k;return k;}
string permToNode(const vector<int>& E,bool row){ vector<pair<int,int>> pairs;for(int k=0;k<j;k++)pairs.emplace_back(row?edges[E[k]].b:edges[E[k]].a,k);sort(pairs.begin(),pairs.end());string p(j,'?');for(int k=0;k<j;k++)p[pairs[k].second]=char('0'+k);return p;}
long long matches=0, contexts=0, rects=0, nullrels=0, rels=0, bad=0, both=0;map<pair<int,int>,long long> shape;map<int,long long> zeros; vector<string> relout;
void visitMatch(const vector<int>& E){++matches;Mask a=0,b=0,da=0,db=0;for(int k:E){a|=1ull<<edges[k].a;b|=1ull<<edges[k].b;da|=nbr[edges[k].b];db|=nbr[edges[k].a];}int row=da==all?node(rows,b):0;int col=db==all?node(cols,a):0;if(!row&&!col){++bad;return;}if(row&&col)++both;string s=key(E);int k=edata.size();assert(eid.emplace(s,k).second);edata.push_back({row,col,s,permToNode(E,true),permToNode(E,false)});}
void visitRect(const vector<int>& E){++contexts; Mask a=all,b=all;for(int k:E){a&=~nbr[edges[k].b];b&=~nbr[edges[k].a];}vector<int>A,B;for(int x=0;x<n;x++){if(a>>x&1)A.push_back(x);if(b>>x&1)B.push_back(x);}if(A.size()<2||B.size()<2)return;
// Choose a zero corner as reference whenever available. This is a unimodular
// change of rectangular cycle basis and leaves only 2/3-term relations.
bool found=false;for(size_t i=0;i<A.size()&&!found;i++)for(size_t k=0;k<B.size();k++)if(id[A[i]][B[k]]<0){swap(A[0],A[i]);swap(B[0],B[k]);found=true;break;}
++rects;++shape[{int(A.size()),int(B.size())}];int z=0;for(int x:A)for(int y:B)z+=id[x][y]<0;++zeros[z];
struct Term{int e;string p;};vector<vector<Term>> grid(A.size(),vector<Term>(B.size(),{-1,""}));
for(int i=0;i<int(A.size());i++)for(int k=0;k<int(B.size());k++){int x=A[i],y=B[k],ex=id[x][y];if(ex<0)continue; vector<int>M=E;M.push_back(ex);sort(M.begin(),M.end());auto it=eid.find(key(M));if(it==eid.end())continue;string p;for(int t:E)p+=char('0'+(lower_bound(M.begin(),M.end(),t)-M.begin()));p+=char('0'+(lower_bound(M.begin(),M.end(),ex)-M.begin()));grid[i][k]={it->second,p};}
for(int i=1;i<int(A.size());i++)for(int k=1;k<int(B.size());k++){++rels; vector<pair<Term,int>> t={{grid[i][k],1},{grid[0][k],-1},{grid[i][0],-1},{grid[0][0],1}};string line;int nn=0;for(auto [v,c]:t)if(v.e>=0){++nn;line+=" "+to_string(v.e)+" "+to_string(c)+" "+v.p;}if(!nn){++nullrels;continue;}relout.push_back(to_string(nn)+line);}}
void enumerate(int target,function<void(const vector<int>&)> visit){vector<int>E;vector<int>C(edges.size());iota(C.begin(),C.end(),0);function<void(const vector<int>&)> rec=[&](const vector<int>& cand){if((int)E.size()==target){visit(E);return;}int need=target-E.size();for(int p=0;p+need<=int(cand.size());p++){int e=cand[p];vector<int>d;set_intersection(cand.begin()+p+1,cand.end(),nextEdge[e].begin(),nextEdge[e].end(),back_inserter(d));if((int)d.size()<need-1)continue;E.push_back(e);rec(d);E.pop_back();}};rec(C);}
int main(int argc,char**argv){if(argc<=2){q=argc>1?stoi(argv[1]):3;sizes.assign(q,3);}else{for(int i=1;i<argc;i++)sizes.push_back(stoi(argv[i]));q=sizes.size();} n=1;m=1;for(int k:sizes){assert(k>=2);n*=k;m*=2;}j=m-1;assert(n<=63&&j<=9);all=(1ull<<n)-1;nbr.resize(n);id.assign(n,vector<int>(n,-1));for(int a=0;a<n;a++)for(int b=0;b<n;b++){int x=a,y=b;bool ok=true;for(int i=0;i<q;i++){ok&=x%sizes[i]!=y%sizes[i];x/=sizes[i];y/=sizes[i];}if(ok){id[a][b]=edges.size();edges.push_back({a,b});nbr[a]|=1ull<<b;}}assert(edges.size()<=65536);nextEdge.resize(edges.size());for(int e=0;e<int(edges.size());e++)for(int f=e+1;f<int(edges.size());f++)if(id[edges[e].a][edges[f].b]<0&&id[edges[f].a][edges[e].b]<0)nextEdge[e].push_back(f);enumerate(j,visitMatch);cerr<<"matches="<<matches<<" goodboth="<<both<<" neither="<<bad<<" edges="<<edata.size()<<" rows="<<rows.size()<<" cols="<<cols.size()<<"\n";enumerate(j-1,visitRect);cerr<<"contexts="<<contexts<<" rectangles="<<rects<<" relations="<<rels<<" null="<<nullrels<<"\n";for(auto [s,v]:shape)cerr<<"shape "<<s.first<<" "<<s.second<<" "<<v<<"\n";for(auto [k,v]:zeros)cerr<<"zeros "<<k<<" "<<v<<"\n";cout<<q<<" "<<j<<" "<<edata.size()<<" "<<rows.size()<<" "<<cols.size()<<" "<<rels<<" "<<relout.size()<<"\n";for(auto&v:edata)cout<<v.row<<" "<<v.col<<" "<<v.rp<<" "<<v.cp<<"\n";for(auto&s:relout)cout<<s<<"\n";}
