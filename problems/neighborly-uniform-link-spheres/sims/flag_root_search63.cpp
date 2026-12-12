// Exact propagation and exhaustive rooted completion for m<=17.
#include <bits/stdc++.h>
using namespace std; using U=uint32_t;
int m,n,NT,NQ,NE,target; vector<U> T,Q,E; vector<int> ti,qi,ei; vector<array<int,4>> qt; vector<array<int,3>> tv,te;vector<vector<int>> tq,vt,et; vector<int> bound,edgeMin,vertTarget;vector<U> g;long long nodes,leaves,valid;vector<vector<U>> sols;
vector<int> bits(U x){vector<int> v;while(x){int i=__builtin_ctz(x);v.push_back(i);x&=x-1;}return v;}
struct S{vector<int8_t> ts,qs,tn,tu,qn,qu,vn,vu,en,eu;int sel=0,un=0;S():ts(NT,-1),qs(NQ,-1),tn(NT,0),tu(NT,m-3),qn(NQ,0),qu(NQ,4),vn(m,0),vu(m,(m-1)*(m-2)/2),en(NE,0),eu(NE,m-2),un(NQ){} };
struct Prop{S &s;vector<int> queue;int pos=0;bool ok=true;Prop(S&ss):s(ss){};
 void t(int i,int b){if(!ok)return;if(s.ts[i]>=0){if(s.ts[i]!=b)ok=false;return;}s.ts[i]=b;queue.push_back(i);for(int j:tq[i]){s.qu[j]--;s.qn[j]+=b;queue.push_back(NT+j);}for(int j:tv[i]){s.vu[j]--;s.vn[j]+=b;queue.push_back(NT+NQ+j);}for(int j:te[i]){s.eu[j]--;s.en[j]+=b;queue.push_back(NT+NQ+m+j);}}
 void q(int i,int b){if(!ok)return;if(s.qs[i]>=0){if(s.qs[i]!=b)ok=false;return;}s.qs[i]=b;s.un--;s.sel+=b;queue.push_back(NT+i);for(int j:qt[i]){s.tu[j]--;s.tn[j]+=b;queue.push_back(j);}}
 bool go(){while(ok&&pos<(int)queue.size()){
  if(s.sel>target||s.sel+s.un<target)return false;
  if(s.sel==target||s.sel+s.un==target){int b=s.sel!=target;for(int j=0;j<NQ;j++)if(s.qs[j]<0)q(j,b);}
  int x=queue[pos++];if(x<NT){int i=x,req=bound[i]?1:2,p=s.tn[i],u=s.tu[i];if(p>req)return false;if(p)t(i,1);if(s.ts[i]<0&&p+u<req)t(i,0);if(s.ts[i]==0){if(p)return false;for(int j:tq[i])if(s.qs[j]<0)q(j,0);}else if(s.ts[i]==1){if(p+u<req)return false;if(p==req||p+u==req){int b=p!=req;for(int j:tq[i])if(s.qs[j]<0)q(j,b);}}}
  else if(x<NT+NQ){int i=x-NT,p=s.qn[i],u=s.qu[i];if(p+u<4)q(i,0);if(p>=3)q(i,1);if(s.qs[i]==1){for(int j:qt[i])t(j,1);}else if(s.qs[i]==0&&p>=2){if(p>2)return false;for(int j:qt[i])if(s.ts[j]<0)t(j,0);}}
  else if(x<NT+NQ+m){int i=x-NT-NQ,p=s.vn[i],u=s.vu[i],k=vertTarget[i];if(p>k||p+u<k)return false;if(p==k||p+u==k){int b=p!=k;for(int j:vt[i])if(s.ts[j]<0)t(j,b);}}
  else {int i=x-NT-NQ-m,p=s.en[i],u=s.eu[i],k=edgeMin[i];if(p+u<k)return false;if(p+u==k)for(int j:et[i])if(s.ts[j]<0)t(j,1);}
 }return ok&&s.sel<=target&&s.sel+s.un>=target;}
};
void check(S&s){leaves++; vector<U> F;for(int q=0;q<NQ;q++)if(s.qs[q]==1)F.push_back(Q[q]);for(int i=0;i<NT;i++)if(bound[i])F.push_back(T[i]|(1U<<m));if(F.size()!=n*(n-3)/2)return;
 vector<set<U>> L(n);vector<U> H(n);set<U> tris;for(U f:F){for(int i:bits(f))tris.insert(f^(1U<<i));}
 set<U> fs(F.begin(),F.end());for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++){U f=(1U<<a)|(1U<<b)|(1U<<c)|(1U<<d);int p=0;for(int i:bits(f))p+=tris.count(f^(1U<<i));if(p==3||(p==4)!=fs.count(f))throw runtime_error("flag closure");}
 for(int v=0;v<n;v++){fill(H.begin(),H.end(),0);int e=0;for(U t:tris)if(t>>v&1){auto z=bits(t^(1U<<v));H[z[0]]|=1U<<z[1];H[z[1]]|=1U<<z[0];e++;}if(e!=3*n-9)return;
  U all=((1U<<n)-1)^(1U<<v);for(int w:bits(all)){U Z=H[w];if(__builtin_popcount(Z)<4)return;for(int x:bits(Z))if(__builtin_popcount(H[x]&Z)!=2)return;U vis=Z&(-Z);while(1){U old=vis;for(int x:bits(vis))vis|=H[x]&Z;if(vis==old)break;}if(vis!=Z)return;}
  U vis=all&(-all);while(1){U old=vis;for(int x:bits(vis))vis|=H[x];if(vis==old)break;}if(vis!=all)return;
 }valid++;sort(F.begin(),F.end());sols.push_back(F);cout<<"FACETS";for(U f:F)cout<<" "<<f;cout<<endl;}
void dfs(S s){nodes++;if(s.sel==target){check(s);return;}int best=-1,bsize=INT_MAX;for(int i=0;i<NT;i++)if(s.ts[i]==1){int req=bound[i]?1:2;if(s.tn[i]>=req)continue;if(s.tu[i]<bsize){best=i;bsize=s.tu[i];if(bsize<=2)break;}}
 if(best<0)return; // all required ridges closed => no connected completion can add facets
 vector<int> choices;for(int q:tq[best])if(s.qs[q]<0)choices.push_back(q);
 for(int j:choices){S a=s;Prop p(a);p.q(j,1);if(p.go())dfs(move(a));Prop z(s);z.q(j,0);if(!z.go())break;if(s.qs[j]!=0)throw runtime_error("branch");if(s.tn[best]>=(bound[best]?1:2)){dfs(move(s));break;}
 }
}
void prep(int m0){m=m0;n=m+1;int N=1<<m;ti.assign(N,-1);qi.assign(N,-1);ei.assign(N,-1);T.clear();Q.clear();E.clear();for(int a=0;a<m;a++)for(int b=a+1;b<m;b++){U e=(1U<<a)|(1U<<b);ei[e]=E.size();E.push_back(e);for(int c=b+1;c<m;c++){U t=e|(1U<<c);ti[t]=T.size();T.push_back(t);for(int d=c+1;d<m;d++){U q=t|(1U<<d);qi[q]=Q.size();Q.push_back(q);}}}NT=T.size();NQ=Q.size();NE=E.size();qt.resize(NQ);tv.resize(NT);te.resize(NT);tq.assign(NT,{});vt.assign(m,{});et.assign(NE,{});for(int i=0;i<NT;i++){auto z=bits(T[i]);for(int j=0;j<3;j++){tv[i][j]=z[j];te[i][j]=ei[T[i]^(1U<<z[j])];vt[z[j]].push_back(i);et[te[i][j]].push_back(i);}}for(int i=0;i<NQ;i++){auto z=bits(Q[i]);for(int j=0;j<4;j++){qt[i][j]=ti[Q[i]^(1U<<z[j])];tq[qt[i][j]].push_back(i);}}}
void root(const vector<U>&gg){g=gg;bound.assign(NT,0);edgeMin.resize(NE);vertTarget.resize(m);target=n*(n-3)/2-(2*m-4);nodes=leaves=valid=0;sols.clear();S s;Prop p(s);for(int i=0;i<NT;i++){int k=0;for(int j:tv[i])k+=__builtin_popcount(g[j]&T[i]);k/=2;if(k==3){bound[i]=1;p.t(i,1);}else if(k==2)p.t(i,0);}for(int i=0;i<NE;i++){auto z=bits(E[i]);edgeMin[i]=4-(int)(g[z[0]]>>z[1]&1);}for(int i=0;i<m;i++)vertTarget[i]=3*n-9-__builtin_popcount(g[i]);for(int i=0;i<NT;i++)p.queue.push_back(i);for(int i=0;i<NQ;i++)p.queue.push_back(NT+i);for(int i=0;i<m;i++)p.queue.push_back(NT+NQ+i);for(int i=0;i<NE;i++)p.queue.push_back(NT+NQ+m+i);if(p.go())dfs(move(s));}
int main(int argc,char**argv){if(argc<3||argc>5)return 2;int mm=atoi(argv[1]);if(mm<6||mm>17)return 2;prep(mm);ifstream f(argv[2]);if(!f)return 2;int start=argc>3?atoi(argv[3]):0,stop=argc>4?atoi(argv[4]):INT_MAX;vector<U> gg(m);int index=0;while(f>>gg[0]){for(int j=1;j<m;j++)if(!(f>>gg[j]))return 2;if(index>=stop)break;if(index>=start){auto now=chrono::steady_clock::now();root(gg);cout<<"ROOT "<<index<<" nodes "<<nodes<<" leaves "<<leaves<<" valid "<<valid<<" secs "<<chrono::duration<double>(chrono::steady_clock::now()-now).count()<<endl;}index++;}}
