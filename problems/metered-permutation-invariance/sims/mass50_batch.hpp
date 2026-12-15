// Exact classical prefix mass for every phase of a frozen-pool fiber.
// A target order contributes the product of its successive literal gap weights.
struct PermMass{uint16_t id;uint8_t next[BMAX];};
map<const Prof*,vector<PermMass>> pmass;
const vector<PermMass>& massplan(const Prof*p,const array<int,6>&key){auto it=pmass.find(p);if(it!=pmass.end())return it->second;auto&v=pmass[p];auto[b,j,off,e,m,k]=key;int a[BMAX]={0,1,2,3,4,5};do{U raw=0;for(int z=0;z<j;z++)raw|=U(a[z])<<(4*z);PermMass u{};u.id=codeid(p,canon(b,j,off,e,m,k,raw));for(int z=0;z<j;z++){int l=z+1;while(l<j&&a[l]<a[z])l++;u.next[z]=l;}v.push_back(u);}while(next_permutation(a,a+j));return v;}
U masssig(U A,U X){assert(!(A&X));U V=ALL^(A|X),sig=0;int i=0;for(U aa=A;aa;aa^=bit(aa),i++){int y=first(aa);U h=V&~((1u<<(y+1))-1);sig|=U(h?first(h):n)<<(5*i);}return sig;}
vector<U> massval(U A,U sig,const Prof*p){int j=pc(A),loc[BMAX+1],i=0;for(U aa=A;aa;aa^=bit(aa))loc[i++]=first(aa);loc[j]=n;U g[BMAX][BMAX+1];for(int a=0;a<j;a++){int h=(sig>>(5*a))&31;assert(h>loc[a]&&h<=n);for(int l=a+1;l<=j;l++)g[a][l]=min(h,loc[l])-loc[a];}
 vector<U> out(p->codes.size());for(auto&u:pmass.at(p)){I x=1;for(int a=0;a<j;a++)x*=g[a][u.next[a]];I v=I(out[u.id])+x;assert(v<=UINT32_MAX);out[u.id]=v;}return out;}
vector<vector<U>> oldmass[BMAX+1][BMAX];
void prepareMass(){for(auto&[key,p]:pt)massplan(&p,key);for(int slot=0;slot<2;slot++){int b=bsize[slot];for(int r=0;r<b;r++){auto&out=oldmass[b][r];if(!out.empty())continue;out.resize(masks[n][r].size());for(U O:masks[n][r]){int e=pc(O&EL),m=pc(O&ML),k=min(K,r);auto*p=profile(b,r,b-r,e,m,k);massplan(p,{b,r,b-r,e,m,k});out[rankmask[O]]=massval(O,masssig(O,0),p);}}}}
struct PairWeight{U start,len,orank;I sum;};
struct DotPhase{
 vector<U> weight,fmass;vector<PairWeight> pairs;int nf=0;
 using Cache=unordered_map<I,vector<U>>;
 void prepare(const Plan&p,int r,U pool,U F,const Prof*pf,Cache&cache){auto&ph=*p.p[r];int j=ph.j;nf=pf->codes.size();weight.resize(ph.nn);pairs.clear();pairs.reserve(ph.offsets.size());fmass.resize(I(masks[p.k][r].size())*nf);unordered_map<U,vector<U>> fc;
  for(U O:masks[p.k][r]){U OP=_pdep_u32(O,pool),sig=masssig(F,OP);auto it=fc.find(sig);if(it==fc.end())it=fc.emplace(sig,massval(F,sig,pf)).first;auto&v=it->second;assert(v.size()==U(nf));copy(v.begin(),v.end(),fmass.begin()+I(rankmask[O])*nf);}
  for(U S:masks[p.k][j]){U SP=_pdep_u32(S,pool);for(U o:masks[p.k-j][r]){U O=_pdep_u32(o,p.all^S),OP=_pdep_u32(O,pool),sig=masssig(SP,OP|F);I key=(I(SP)<<30)|sig;auto it=cache.find(key);if(it==cache.end()){if(cache.size()>=50000)cache.clear();it=cache.emplace(key,massval(SP,sig,ph.pn[S])).first;}auto&nm=it->second;auto&om=oldmass[p.b][r][rankmask[OP]];assert(nm.size()==ph.pn[S]->codes.size()&&om.size()==ph.po[O]->codes.size());U start=ph.base(S,O),z=start;I sum=0;for(U a:nm)for(U c:om){I x=I(a)*c;assert(x<=UINT32_MAX);weight[z++]=x;sum+=x;}pairs.push_back({start,z-start,rankmask[O],sum});}}
  assert(pairs.size()==ph.offsets.size());}
 pair<Z,Z> dot(const I*x,int cf,int lanes=1,int lane=0)const{Z out=0,total=0;for(auto&g:pairs){U f=fmass[I(g.orank)*nf+cf];Z s=0;for(U i=g.start;i<g.start+g.len;i++)s+=Z(weight[i])*x[I(i)*lanes+lane];out+=s*f;total+=Z(g.sum)*f;}return{out,total};}
};
