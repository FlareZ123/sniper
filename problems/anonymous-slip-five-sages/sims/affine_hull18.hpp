// Full local affine-hull propagation. For each pattern set, add every
// affine equality of its ten projected view-color indicators. Then project
// the global affine solution space onto each seat and each conflict edge.
// This is an exact finite-field relaxation, not an assertion of one-hot lift.
struct Small {
 uint32_t a=0,b=0;
 int get(int i)const{return (a>>i&1)+2*(b>>i&1);}
 void set(int i,int v){a&=~(1u<<i);b&=~(1u<<i);if(v==1)a|=1u<<i;else if(v==2)b|=1u<<i;}
 int first()const{return (a|b)?__builtin_ctz(a|b):32;}
 void neg(int p){if(p==3)swap(a,b);}
 void add(Small t,int p){if(p==2){a^=t.a;return;}uint32_t x=a,y=b,z=t.a,w=t.b,u=~(x|y),v=~(z|w);a=(u&z)|(x&v)|(y&w);b=(u&w)|(y&v)|(x&z);}
};
Small PP[243];
vector<array<Pat,3>> tab[2];
D pairtab[2][81][3][21];
int powi(int p,int n){int v=1;while(n--)v*=p;return v;}
int dotSmall(Small a,Small b,int p){if(p==2)return __builtin_parity(a.a&b.a);return (__builtin_popcount(a.a&b.a)+__builtin_popcount(a.b&b.b)+2*(__builtin_popcount(a.a&b.b)+__builtin_popcount(a.b&b.a)))%3;}
int codeSmall(Small a,int p,int n){int z=0;for(int i=n-1;i>=0;i--)z=z*p+a.get(i);return z;}
Small decodeSmall(int z,int p,int n){Small a;for(int i=0;i<n;i++)a.set(i,z%p),z/=p;return a;}
void hull_init(){
 for(int i=0;i<243;i++)for(int j=0;j<5;j++)if(pc[i][j]<2)PP[i].set(2*j+pc[i][j],1);
 for(int k=0;k<2;k++){int p=k+2;tab[k].resize(powi(p,10));for(int z=0;z<(int)tab[k].size();z++){Small a=decodeSmall(z,p,10);for(int i=0;i<243;i++)tab[k][z][dotSmall(a,PP[i],p)].set(i);}
  for(int z=0;z<powi(p,4);z++){Small a=decodeSmall(z,p,4);for(int i=0;i<21;i++)for(int j=0;j<21;j++)if(i!=j){Small b;b.set(0,HH[i][0]%p);b.set(1,HH[i][1]%p);b.set(2,HH[j][0]%p);b.set(3,HH[j][1]%p);pairtab[k][z][dotSmall(a,b,p)][i]|=1u<<j;}}
 }
}
// All affine equalities on a seat's ten indicator coordinates, derived
// from differences of every surviving pattern from the first pattern.
bool addHull(Linear&L,int k,int s,Pat pats,const State&st){
 int p=k+2;int bound=0;for(int v:SS[s])bound+=__builtin_popcount(st.x[v])-1;if(bound==10&&pats.count()==243)return true;
 int base=pats._Find_first();assert(base<243);Small origin=PP[base],neg=origin;neg.neg(p);Small pv[10];bool used[10]={};int rank=0;
 for(int i=pats._Find_next(base);i<243;i=pats._Find_next(i)){
  Small r=PP[i];r.add(neg,p);while(r.first()<10){int j=r.first();if(!used[j]){if(r.get(j)==2)r.neg(p);pv[j]=r;used[j]=true;rank++;break;}Small q=pv[j];if(r.get(j)==1)q.neg(p);r.add(q,p);}if(rank==bound)return true;
 }
 // Free coordinates of an orthogonal vector determine pivot coordinates
 // by backward substitution. Each free unit gives one nullspace basis row.
 for(int free=0;free<10;free++)if(!used[free]){
  Small rel;rel.set(free,1);for(int j=9;j>=0;j--)if(used[j])rel.set(j,(p-dotSmall(pv[j],rel,p))%p);
  LinRow r;for(int i=0;i<10;i++)r.set(SS[s][i/2]+100*(i%2),rel.get(i));
  if(!L.equation(r,dotSmall(rel,origin,p)))return false;
 }
 return true;
}
// Compute every global variable as an affine function of the free variables.
void expressions(const Linear&L,array<LinRow,200>&out){int p=L.p;
 for(int i=199;i>=0;i--){LinRow r;if(!L.used[i])r.set(i,1);else{auto q=L.pivot[i];r.set(200,(p-q.get(200))%p);for(int j=i+1;j<200;j++){int z=q.get(j);if(!z)continue;LinRow t=out[j];if(z==1)t.neg(p);r.add(t,p);}}out[i]=r;}
}
// Project an affine map into n output coordinates. A dependence among the
// reduced coefficient rows gives a linear relation on output values.
vector<pair<Small,int>> relations(const LinRow*forms,int n,int p){
 LinRow pv[16];Small co[16];int piv[16],rank=0;vector<pair<Small,int>>out;out.reserve(n);
 for(int i=0;i<n;i++){
  LinRow r=forms[i];Small t;t.set(i,1);for(;;){int j=r.first();if(j>=200){out.push_back({t,j==200?r.get(200):0});break;}int u=-1;for(int a=0;a<rank;a++)if(piv[a]==j){u=a;break;}
   if(u<0){if(r.get(j)==2)r.neg(p),t.neg(p);pv[rank]=r;co[rank]=t;piv[rank++]=j;break;}
   LinRow q=pv[u];Small z=co[u];if(r.get(j)==1)q.neg(p),z.neg(p);r.add(q,p);t.add(z,p);
  }
 }
 return out;
}
vector<pair<LinRow,int>> extraEq[2];
bool full_affine(State&st,bool&chg,bool edges=true){
 Linear L[2]={Linear(2),Linear(3)};
 for(int k=0;k<2;k++){
  for(auto [r,c]:extraEq[k])if(!L[k].equation(r,c))return false;
  for(int d=0;d<(int)dirs[k].size();d++){
   for(int v=0;v<100;v++){int z=constant(st.x[v],vd[k][d]);if(z>=0&&!L[k].equation(VF[k][v][d],z))return false;}
   for(int s=0;s<120;s++){int z=constant(st.h[s],hd[k][d]);if(z>=0&&!L[k].equation(HF[k][s][d],z))return false;}
  }
  for(int s=0;s<120;s++)if(!addHull(L[k],k,s,st.pat[s],st))return false;
 }
 array<LinRow,200>expr[2];LinRow he[2][120][2];
 for(int k=0;k<2;k++){int p=k+2;expressions(L[k],expr[k]);
  for(int s=0;s<120;s++){
   LinRow a[10];for(int i=0;i<10;i++){a[i]=expr[k][SS[s][i/2]+100*(i%2)];he[k][s][i%2].add(a[i],p);}
   Pat w=st.pat[s];for(auto [r,c]:relations(a,10,p))w&=tab[k][codeSmall(r,p,10)][c];
   if(!restrictPat(st,s,w,chg)||!restrictH(st,s,hist(w),chg))return false;
  }
 }
 if(!edges)return true;
 for(auto [s,t]:FF){D q[21];for(int i=0;i<21;i++)q[i]=ALL^(1u<<i);bool found=false;
  for(int k=0;k<2;k++){int p=k+2;LinRow forms[4]={he[k][s][0],he[k][s][1],he[k][t][0],he[k][t][1]};
   auto r=relations(forms,4,p);if(r.empty())continue;found=true;for(auto [a,b]:r){int z=codeSmall(a,p,4);for(int i=0;i<21;i++)q[i]&=pairtab[k][z][b][i];}
  }
  if(!found)continue;D u=0,v=0;for(D x=st.h[s];x;x&=x-1){int j=__builtin_ctz(x);D y=st.h[t]&q[j];if(y)u|=1u<<j,v|=y;}
  if(!restrictH(st,s,u,chg)||!restrictH(st,t,v,chg))return false;
 }
 return true;
}
