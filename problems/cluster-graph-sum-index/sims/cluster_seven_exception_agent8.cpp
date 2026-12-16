// Exact all-ratio exceptional seven-fiber sieve; see four-ten-large-fiber-agent8.md.
#include <bits/stdc++.h>
using namespace std;
using C=vector<int>;
struct Pair {C labels,colors;};
bool disj(const C&a,const C&b){size_t i=0,j=0;while(i<a.size()&&j<b.size()){if(a[i]==b[j])return false;if(a[i]<b[j])i++;else j++;}return true;}
C unite(const C&a,const C&b){C r;set_union(a.begin(),a.end(),b.begin(),b.end(),back_inserter(r));return r;}
long long cases=0,allpairs=0,allanchor=0,nodes=0;map<int,long long> hists;
bool check(int a,int b,bool verbose=false){C B={0,a,a+b,2*a+b,3*a+b,3*a+2*b,4*a+2*b},P;for(int i=0;i<7;i++)for(int j=0;j<i;j++)P.push_back(B[i]+B[j]);sort(P.begin(),P.end());P.erase(unique(P.begin(),P.end()),P.end());if(P.size()!=13)return false;for(int& x:B)x*=2;for(int&x:P)x*=2;++cases;
 C verts;for(int x:P)for(int y:P)if(x<y)for(int z:P)if(z!=x&&z!=y){int v=(x+y-z)/2;if(!binary_search(B.begin(),B.end(),v))verts.push_back(v);}sort(verts.begin(),verts.end());verts.erase(unique(verts.begin(),verts.end()),verts.end());
 int n=verts.size();vector<C> adj(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(binary_search(P.begin(),P.end(),verts[i]+verts[j]))adj[i].push_back(j);array<vector<C>,8> cl;C cur;
 function<void(C)> dfs=[&](C cand){if(cur.size()>=3){C c;for(int i:cur)c.push_back(verts[i]);cl[cur.size()].push_back(move(c));}if(cur.size()==7)return;for(int v:cand){C next;set_intersection(cand.begin(),cand.end(),adj[v].begin(),adj[v].end(),back_inserter(next));cur.push_back(v);dfs(move(next));cur.pop_back();}};
 for(int i=0;i<n;i++){cur={i};dfs(adj[i]);}cur.clear();
 auto make=[&](const C&A,const C&D,Pair&out){if(!disj(A,D))return false;C Q;for(int x:A)for(int y:D){int z=x+y;if(binary_search(P.begin(),P.end(),z))return false;Q.push_back(z);}sort(Q.begin(),Q.end());Q.erase(unique(Q.begin(),Q.end()),Q.end());if(Q.size()>13)return false;out={unite(A,D),move(Q)};return true;};
 vector<Pair> first,others;Pair p;
 for(auto&D:cl[3])if(make(B,D,p))first.push_back(move(p));if(first.empty())return false;
 for(int k=3;k<=5;k++)for(int i=0;i<(int)cl[k].size();i++)for(int j=(k==5?i+1:0);j<(int)cl[10-k].size();j++)if(make(cl[k][i],cl[10-k][j],p))others.push_back(move(p));
 sort(others.begin(),others.end(),[](auto&x,auto&y){return tie(x.labels,x.colors)<tie(y.labels,y.colors);});others.erase(unique(others.begin(),others.end(),[](auto&x,auto&y){return x.labels==y.labels&&x.colors==y.colors;}),others.end());allpairs+=others.size();allanchor+=first.size();hists[others.size()]++;
 if(verbose)cerr<<"ratio "<<a<<":"<<b<<" vertices="<<n<<" cliques "<<cl[3].size()<<","<<cl[4].size()<<","<<cl[5].size()<<","<<cl[6].size()<<","<<cl[7].size()<<" anchorpairs="<<first.size()<<" otherpairs="<<others.size()<<"\n";
 vector<int> sol;C q;
 function<bool(const C&,const C&,int,int)> pack=[&](const C&L,const C&Q,int start,int need){++nodes;if(!need){q=Q;return true;}for(int i=start;i+need<=(int)others.size();i++){auto&r=others[i];if(!disj(L,r.labels))continue;C next=unite(Q,r.colors);if(next.size()>13)continue;sol.push_back(i);if(pack(unite(L,r.labels),next,i+1,need-1))return true;sol.pop_back();}return false;};
 for(auto&f:first){sol.clear();if(pack(f.labels,f.colors,0,3)){cout<<"FOUND a="<<a<<" b="<<b<<" colors="<<q.size()+P.size()<<"\n";for(int x:f.labels)cout<<x<<",";cout<<"\n";for(int i:sol){for(int x:others[i].labels)cout<<x<<",";cout<<"\n";}return true;}}return false;
}
int main(){if(check(25,1,true))return 0;for(int a=1;a<=24;a++)for(int b=1;b<=42;b++)if(gcd(a,b)==1){if(check(a,b))return 0;}cout<<"NO FOUND cases="<<cases<<" anchorpairs="<<allanchor<<" otherpairs="<<allpairs<<" searchnodes="<<nodes<<"\n";for(auto[k,n]:hists)cout<<k<<":"<<n<<" ";cout<<"\n";}
