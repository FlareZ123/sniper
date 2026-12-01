#include <bits/stdc++.h>
using namespace std;using U=uint64_t;
struct Solver{int n,s;vector<pair<int,int>>es;int ei[10][10];vector<U>mask;vector<vector<U>>match;vector<vector<int>>pmt;vector<U>Ts;vector<int>trip;
Solver(int n):n(n),s((n-1)/2){memset(ei,-1,sizeof ei);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){ei[i][j]=ei[j][i]=es.size();es.push_back({i,j});}mask.resize(1<<n);pmt.resize(1<<n);for(int m=0;m<(1<<n);m++){if(__builtin_popcount(m)%2)continue;recpm(m,0,pmt[m]);}for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){trip.push_back((1<<a)|(1<<b)|(1<<c));Ts.push_back((1ull<<ei[a][b])|(1ull<<ei[a][c])|(1ull<<ei[b][c]));}}
void recpm(int v,U cur,vector<int>&out){if(!v){out.push_back((int)cur);return;}int a=__builtin_ctz(v);v^=1<<a;for(int z=v;z;z&=z-1){int b=__builtin_ctz(z);recpm(v^(1<<b),cur|(1ull<<ei[a][b]),out);}}
bool pm(U H,int v){for(int x:pmt[v])if((H&x)==(U)x)return true;return false;}
bool crit(U H){int v=(1<<n)-1;for(int i=0;i<(int)trip.size();i++)if(__builtin_popcountll(H&Ts[i])>=2&&!pm(H,v^trip[i]))return false;for(int i=0;i<n;i++){int d=0;for(int j=0;j<n;j++)if(i!=j)d+=bool(H>>ei[i][j]&1);if(d<2)return false;}return true;}
vector<U> allmax(U H,U F){int vert=0;int left[40],center[40],right[40];U centers=0;for(int i=0;i<(int)es.size();i++)if(H>>i&1){left[i]=vert++;if(F>>i&1){center[i]=vert++;right[i]=vert++;centers|=1ull<<center[i];}else center[i]=right[i]=-1;}
 vector<U>sets;for(int v=0;v<n;v++)for(int z:pmt[((1<<n)-1)^(1<<v)])if((H&z)==(U)z){U A=centers;for(int i=0;i<(int)es.size();i++)if(z>>i&1){A|=1ull<<left[i];if(F>>i&1){A|=1ull<<right[i];A^=1ull<<center[i];}}sets.push_back(A);for(int i=0;i<(int)es.size();i++)if((F>>i&1)&&((es[i].first==v)||(es[i].second==v))){assert(!(z>>i&1));sets.push_back((A^(1ull<<center[i]))|(1ull<<(es[i].first==v?left[i]:right[i])));}}
 return sets;}
bool bad(U H,U F){auto sets=allmax(H,F);if(sets.empty())return false;for(int i=0;i<(int)sets.size();i++)for(int j=i+1;j<(int)sets.size();j++)if(!(sets[i]&sets[j]))return false;return true;}
U fm(vector<pair<int,int>>f){U z=0;for(auto[i,j]:f)z|=1ull<<ei[i][j];return z;}void print(U H,U F){cout<<"H=";for(int i=0;i<(int)es.size();i++)if(H>>i&1)cout<<es[i].first<<es[i].second<<",";cout<<" F=";for(int i=0;i<(int)es.size();i++)if(F>>i&1)cout<<es[i].first<<es[i].second<<",";cout<<endl;}
};
int main(){for(int n:{5,7}){Solver s(n);U full=(1ull<<s.es.size())-1;int maxf=n==5?5:3;vector<vector<pair<int,int>>> reps={{{0,1},{0,2},{1,2}},{{0,1},{0,2},{0,3}},{{0,1},{1,2},{2,3}},{{0,1},{1,2},{3,4}},{{0,1},{2,3},{4,5}}};long long nh=0,nf=0;map<int,int>best;for(int f=1;f<=maxf;f++)best[f]=100;auto test=[&](U H,U F){int f=__builtin_popcountll(F);int ord=__builtin_popcountll(H)+2*f;if(ord>=best[f])return;nf++;if(s.bad(H,F)){best[f]=ord;cout<<"BEST nbase="<<n<<" alpha="<<s.s+f<<" order="<<ord<<" maxsets="<<s.allmax(H,F).size()<<endl;s.print(H,F);}};
 if(n==5){for(U H=0;H<=full;H++)if(s.crit(H)){nh++;for(U F=H;F;F=(F-1)&H)if(__builtin_popcountll(F)<=maxf)test(H,F);}}
 else{for(U H=0;H<=full;H++)if(s.crit(H)){nh++;for(auto r:vector<vector<pair<int,int>>>{{{0,1}},{{0,1},{0,2}},{{0,1},{2,3}}}){U F=s.fm(r);if((H&F)==F)test(H,F);}for(auto&r:reps){U F=s.fm(r);if((H&F)==F)test(H,F);}}}
 cout<<"DONE n="<<n<<" critical bases="<<nh<<" tested split sets="<<nf;for(auto[f,b]:best)cout<<" f="<<f<<" min="<<b;cout<<endl;
 }}
