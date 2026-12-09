// Uncapped exact certificate for independent left/right boundary words.
#define main previous_window_main
#include "exclusive_m4_scalar_window_agent31.cpp"
#undef main
#include <sstream>
#include <unordered_set>
const string alphabet="0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
int digit(char c){auto i=alphabet.find(c);assert(i!=string::npos);return int(i);}
P palette(string s){assert(s.size()==5);P p{};for(int i=0;i<5;i++)p[i]=digit(s[i]);return p;}
struct Mid {
 int h,n,m=0;vector<pair<int,int>> D;vector<vector<int>> adj;vector<vector<char>> edge;
 Mid(string s):h(digit(s.at(0))),n(2*h),adj(n),edge(n,vector<char>(n)){
  assert(h>4&&s.size()%2==1);set<pair<int,int>> d;
  for(size_t j=1;j<s.size();j+=2){int k=digit(s[j]),i=digit(s[j+1]);assert((k==0||k==1||k==4)&&i>=0&&i+k<h&&i+k>=4&&i<h-4);assert(d.emplace(k,i).second);D.emplace_back(k,i);}
  for(int k:{0,1,4})for(int i=0;i<h-k;i++)if(!d.count({k,i})){int j=h+i+k;adj[i].push_back(j);adj[j].push_back(i);edge[i][j]=edge[j][i]=1;m++;}
  vector<char> seen(n);seen[0]=1;vector<int> q{0};for(size_t i=0;i<q.size();i++)for(int j:adj[q[i]])if(!seen[j])seen[j]=1,q.push_back(j);assert((int)q.size()==n);
 }
 bool side(int v)const{return v>=h;}
};
vector<int> reversed(Automaton&a,const vector<int>&S){vector<int>T;for(int s:S){ull w=a.states[s],r=0;for(int i=0;i<7;i++){r=5*r+w%5;w/=5;}assert(w==0);T.push_back(a.lookup(r));}sort(T.begin(),T.end());return T;}
struct Search {
 const Mid&g;Automaton&a;P p;vector<int>x,ass,nb,idx,F,occ[2],rslot;int B,count=0,right=0;uint64_t nodes=0;bool found=false;const vector<int>*target;vector<pair<int,int>> cand;unordered_set<int> out;
 Search(const Mid&g,Automaton&a,int st,const vector<int>*target=nullptr):g(g),a(a),p(a.p),x(g.n),ass(g.n),nb(g.n),idx(g.n,-1),rslot(g.n,-1),B((g.n+2)*p[4]+1),target(target){
  occ[0].assign(2*B+1,-1);occ[1].assign(2*B+1,-1);auto&q=a.pos[st];for(int i=0;i<4;i++){place(i,q[i]);place(g.h+i,q[4+i]);}
  if(target){for(int i=0;i<4;i++){rslot[g.h-4+i]=i;rslot[2*g.h-4+i]=4+i;}for(int i=0;i<g.n;i++)if(ass[i]&&rslot[i]>=0){filter(i,x[i]);right++;}}
 }
 void addF(int i){if(idx[i]<0){idx[i]=F.size();F.push_back(i);}}
 void delF(int i){if(idx[i]>=0){int t=idx[i],j=F.back();F[t]=j;idx[j]=t;F.pop_back();idx[i]=-1;}}
 void place(int i,int z){assert(!ass[i]&&abs(z)<B);x[i]=z;ass[i]=1;count++;assert(occ[g.side(i)][B+z]==-1);occ[g.side(i)][B+z]=i;delF(i);for(int j:g.adj[i]){nb[j]++;if(!ass[j])addF(j);}}
 void undo(int i){occ[g.side(i)][B+x[i]]=-1;count--;ass[i]=0;for(int j:g.adj[i]){nb[j]--;if(!nb[j]&&!ass[j])delF(j);}if(nb[i])addF(i);}
 bool allowed(int i,int z){if(abs(z)>=B)return false;bool s=g.side(i);if(occ[s][B+z]>=0)return false;int k=0;for(ll c:p){int q=z+(s?-c:c);if(abs(q)>=B)continue;int j=occ[!s][B+q];if(j>=0){if(!g.edge[i][j])return false;k++;}}return k==nb[i];}
 void filter(int i,int z){int slot=rslot[i];if(slot<0)return;if(!right){cand.clear();cand.reserve(target->size());for(int t:*target)cand.push_back({t,z-a.pos[t][slot]});}else cand.erase(remove_if(cand.begin(),cand.end(),[&](pair<int,int> q){return a.pos[q.first][slot]+q.second!=z;}),cand.end());}
 bool permitted(int i,int z){int slot=rslot[i];if(slot<0||!right)return true;for(auto[t,q]:cand)if(a.pos[t][slot]+q==z)return true;return false;}
 void dfs(){if(target&&found)return;nodes++;if(target&&right&&cand.empty())return;
  if(count==g.n){found=true;if(target){assert(right==8);return;}ull w=0;for(int i=g.h-4;i<g.h;i++){if(i>g.h-4)w=w*5+a.color(x[g.h+i]-x[i-1]);w=w*5+a.color(x[g.h+i]-x[i]);}out.insert(a.lookup(w));return;}
  int best=-1,nBest=6,dBest=-1;P poss{};for(int i:F){int j=-1;for(int k:g.adj[i])if(ass[k]){j=k;break;}assert(j>=0);P q{};int n=0;for(ll c:p){int z=x[j]+(g.side(i)?c:-c);if(allowed(i,z)&&permitted(i,z))q[n++]=z;}if(!n)return;int d=nb[i]*4+g.adj[i].size()+(rslot[i]>=0?8:0);if(n<nBest||(n==nBest&&d>dBest)){best=i;nBest=n;dBest=d;poss=q;if(n==1)break;}}
  assert(best>=0);for(int j=0;j<nBest;j++){bool end=rslot[best]>=0;vector<pair<int,int>> prev;if(end){prev=cand;filter(best,poss[j]);right++;}place(best,poss[j]);dfs();undo(best);if(end){right--;cand=move(prev);}if(target&&found)break;}
 }
};
vector<string> word(string s){vector<string>w;if(s=="-")return w;stringstream f(s);while(getline(f,s,',')){assert(!s.empty());w.push_back(s);}return w;}
vector<int> propagate(Automaton&a,vector<int>S,const vector<string>&w,uint64_t &nodes){for(auto const&x:w){Mid g(x);if(g.h==5&&g.D.empty()){S=a.step(S,0);continue;}if(g.h==5&&g.D==vector<pair<int,int>>{{4,0}}){S=a.step(S,1);continue;}vector<char> mark(a.states.size());vector<int>T;for(int i:S){Search e(g,a,i);e.dfs();nodes+=e.nodes;for(int j:e.out)if(!mark[j])mark[j]=1,T.push_back(j);}sort(T.begin(),T.end());S=move(T);if(S.empty())break;}return S;}
bool rank3(P p){using R=array<int,4>;R u{},v{};int r=0;for(int a=-5;a<=5;a++)for(int b=-5;b<=5;b++)for(int c=-5;c<=5;c++)for(int d=-5;d<=5;d++){R w{a,b,c,d};if(!(a||b||c||d)||max(0,-a-b-c-d)+max(0,a)+max(0,b)+max(0,c)+max(0,d)>5||a*p[1]+b*p[2]+c*p[3]+d*p[4])continue;if(!r){u=w;r=1;continue;}if(r==1){bool independent=false;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(u[i]*w[j]!=u[j]*w[i])independent=true;if(independent)v=w,r=2;continue;}for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(u[i]*(v[j]*w[k]-v[k]*w[j])-u[j]*(v[i]*w[k]-v[k]*w[i])+u[k]*(v[i]*w[j]-v[j]*w[i]))return true;}return false;}
int main(int argc,char**argv){assert(argc==4);set<P>seen;string s,line;for(int f=1;f<=2;f++){ifstream in(argv[f]);assert(in);int n=0;while(getline(in,line)){if(line.empty())continue;assert(line.size()>=5);assert(seen.insert(palette(line.substr(0,5))).second);n++;}assert(n==(f==1?141:375));}
 ifstream in(argv[3]);assert(in);int count=0,nw=0,np=0,nm=0;uint64_t nodes=0,anchors=0;set<tuple<string,string,string,string>>specs;string l,r,m,mode;
 while(in>>s>>l>>r>>m>>mode){P p=palette(s),rev{};for(int i=0;i<5;i++)rev[i]=p[4]-p[4-i];assert(p[0]==0&&p[4]<=40&&p<=rev&&is_sorted(p.begin(),p.end())&&set<ll>(p.begin(),p.end()).size()==5&&gcd(gcd(p[1],p[2]),gcd(p[3],p[4]))==1&&shortrel(p)&&rank3(p));assert(seen.insert(p).second);int at;size_t last;assert(!dead(p,6,word6,at,last));W=4;Automaton a(p);auto S=runword(a,a.initial(),longword(),at);S=runword(a,move(S),word4,at);assert(!S.empty());anchors+=S.size();auto L=propagate(a,S,word(l),nodes),R=reversed(a,propagate(a,S,word(r),nodes));
  if(mode=="word"){assert(r=="-"&&m=="-"&&L.empty());nw++;}else if(mode=="pair"){assert(m=="-");vector<int>I;set_intersection(L.begin(),L.end(),R.begin(),R.end(),back_inserter(I));assert(I.empty());np++;}else{assert(mode=="middle"&&m!="-");Mid g(m);for(int i:L){Search e(g,a,i,&R);e.dfs();nodes+=e.nodes;assert(!e.found);}nm++;}
  specs.emplace(l,r,m,mode);count++;cout<<s<<" "<<L.size()<<" "<<R.size()<<" "<<nodes<<endl;
 }
 long long N=0,E=0;for(auto const&[l,r,m,mode]:specs){long long n=mode=="word"?1376:2*1376-4,e=mode=="word"?3881:2*3881-7;auto w=word(l),v=word(r);w.insert(w.end(),v.begin(),v.end());if(m!="-")w.push_back(m);for(auto const&x:w){Mid g(x);n+=g.h-4;e+=g.m-7;}N+=n;E+=e+1;}
 cout<<"PASS "<<count<<" targets ("<<nw<<" word, "<<np<<" pair, "<<nm<<" middle), "<<specs.size()<<" distinct pieces, "<<anchors<<" initial anchors, "<<nodes<<" nodes; graph "<<1906910+2*N<<" vertices "<<2688278+E<<" edges; "<<590-count<<" remain\n";
}
