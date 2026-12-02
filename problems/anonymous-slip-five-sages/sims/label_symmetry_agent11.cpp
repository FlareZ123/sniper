#include <bits/stdc++.h>
using namespace std;
using View=array<int,3>; using Seat=array<int,5>; using Tab=array<int,3>; using Cstr=vector<pair<int,Tab>>;
array<Seat,4> G={Seat{0,1,2,3,4},Seat{1,0,3,2,4},Seat{2,3,0,1,4},Seat{3,2,1,0,4}};
int w[]={1,6,36},flip[4]={0,1,0,1};
pair<View,int> canon(View x){pair<View,int> best={x,0};for(int i=0;i<4;i++){View y=x;for(int &a:y)if(a!=5)a=G[i][a];if(y<best.first)best={y,flip[i]};}return best;}
vector<Cstr> constraints; int nv; long long nodes=0,fail=0;vector<int> model;
bool dfs(vector<int> dom){nodes++;while(true){bool changed=false;for(auto &cs:constraints){int count=0,unk=0,vi=-1;Tab vtab{};for(auto [i,t]:cs){int m=dom[i],a=__builtin_ctz(m);bool fixed=true;for(int b=a+1;b<3;b++)if((m&(1<<b))&&t[b]!=t[a])fixed=false;if(fixed)count+=t[a];else{unk++;vi=i;vtab=t;}}
 if(!unk){if(!count){fail++;return false;}}
 else if(unk==1){int m=dom[vi];for(int c=0;c<3;c++)if((m&(1<<c))&&count+vtab[c]==0)m&=~(1<<c);if(!m){fail++;return false;}if(m!=dom[vi]){dom[vi]=m;changed=true;}}
 }if(!changed)break;}
 int best=-1,bscore=-1,bd=4;vector<int> score(nv);for(auto&cs:constraints){int unk=0;for(auto [i,t]:cs)if(__builtin_popcount(dom[i])>1)unk++;if(unk>1){int w=1<<(max(0,8-unk));for(auto [i,t]:cs)if(__builtin_popcount(dom[i])>1)score[i]+=w;}}
 for(int i=0;i<nv;i++){int d=__builtin_popcount(dom[i]);if(d>1&&(d<bd||(d==bd&&score[i]>bscore))){best=i;bscore=score[i];bd=d;}}
 if(best<0){model=dom;return true;}for(int c=0;c<3;c++)if(dom[best]&(1<<c)){auto nd=dom;nd[best]=1<<c;if(dfs(nd))return true;}return false;
}
int main(int argc,char**argv){assert(argc==2); int mode=atoi(argv[1]); assert(mode>=0 && mode<=2); if(mode==0)fill(flip,flip+4,0); if(mode==2)G={Seat{0,1,2,3,4},Seat{1,2,3,0,4},Seat{2,3,0,1,4},Seat{3,0,1,2,4}};map<View,int> id;vector<array<View,5>> raw;vector<array<pair<int,int>,5>> cv;Seat p={0,1,2,3,4};do{array<View,5>a;array<pair<int,int>,5>b;for(int j=0;j<5;j++){a[j]={j?p[j-1]:5,p[j],j<4?p[j+1]:5};auto [v,f]=canon(a[j]);if(!id.count(v)){int k=id.size();id[v]=k;}b[j]={id[v],f};}raw.push_back(a);cv.push_back(b);}while(next_permutation(p.begin(),p.end()));nv=id.size();set<Cstr> C;
 for(int i=0;i<120;i++)for(int j=i+1;j<120;j++){bool same=false;for(auto x:raw[i])for(auto y:raw[j])same|=x==y;if(!same)continue;map<int,Tab> c;for(auto[x,f]:cv[i])for(int a=0;a<3;a++)c[x][a]+=w[f&&a<2?1-a:a];for(auto[x,f]:cv[j])for(int a=0;a<3;a++)c[x][a]-=w[f&&a<2?1-a:a];Cstr a;for(auto [i,t]:c)if(t!=Tab{})a.push_back({i,t});if(a.empty()){cout<<"immediate contradiction\n";return 0;}Cstr b=a;for(auto&x:b)for(auto&k:x.second)k=-k;C.insert(min(a,b));}constraints.assign(C.begin(),C.end());cout<<nv<<" variables, "<<constraints.size()<<" constraints\n"<<flush;vector<int> dom(nv,7); // global swap of 0,1 commutes with the equivariance
 dom[0]=5;bool sat=dfs(dom);cout<<(sat?"SAT":"UNSAT")<<" nodes "<<nodes<<" fail "<<fail<<"\n"; assert(nv==25 && !sat); const long long expected_nodes[]={204041,394447,314049}, expected_fail[]={126288,228693,179159}; assert(nodes==expected_nodes[mode] && fail==expected_fail[mode]);if(sat){for(auto [v,i]:id)cout<<v[0]<<" "<<v[1]<<" "<<v[2]<<" "<<__builtin_ctz(model[i])<<"\n";} }
