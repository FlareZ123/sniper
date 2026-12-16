from pathlib import Path
s=Path('meter_pair_spatial43.cpp').read_text()
s=s.replace('int n,L,G,t,B,Hcap,nb[12],signum,A,D;Q ALL;', 'int n,L,L0,G,t,B,Hcap,nb[12],signum,A,D;Q ALL,LOW,ORIENT=1u<<16;')
s=s.replace('out.two[x][y]=min(out.two[x][y],z);out.two[y][x]=min(out.two[y][x],z);','out.two[x][y]=z;')
a=s.index('struct Ranker{');b=s.index('vector<vector<shared_ptr<Ranker>>> rk;',a)
s=s[:a]+'''// A pair is ordered if its visible mask touches [0,L0); otherwise unordered.
// A reverse orientation bit means the larger visible/tail category is older.
struct Ranker{vector<int> bs;int all,Nl,Nh,Nt;vector<U> ct;U N;
 Ranker(vector<int> a):bs(move(a)),all(0),Nl(L0+1),Nh(L-L0+1),Nt(Hcap+1),ct((U(1)<<B)*Nl*Nh*Nt){for(int j=0;j<B;j++)if(bs[j])all|=1<<j;for(int l=0;l<=L0;l++)for(int s=0;s<=L-L0;s++)for(int h=0;h<=Hcap;h++)at(0,l,s,h)=1;for(int m=1;m<(1<<B);m++)if(!(m&~all)){int j=first(m),r=m^(1<<j),b=bs[j];for(int l=0;l<=L0;l++)for(int s=0;s<=L-L0;s++)for(int h=0;h<=Hcap;h++){U ans=0;for(int x=0;x<=min(b,l);x++)for(int y=max(0,b-x-h);y<=min(b-x,s);y++)ans+=C[l][x]*C[s][y]*(1+(b==2&&x>0))*at(r,l-x,s-y,h-b+x+y);at(m,l,s,h)=ans;}}N=at(all,L0,L-L0,Hcap);assert(N>0);}
 U& at(int m,int l,int s,int h){return ct[((U(m)*Nl+l)*Nh+s)*Nt+h];}U get(int m,int l,int s,int h)const{return ct[((U(m)*Nl+l)*Nh+s)*Nt+h];}
 void unpack(U z,int mask,Q &avail,int &h,Q*m)const{while(mask){int i=first(mask),b=bs[i],l=pc(avail&LOW),s=pc(avail&~LOW);mask^=1<<i;bool found=false;for(int x=0;x<=min(b,l)&&!found;x++)for(int y=max(0,b-x-h);y<=min(b-x,s);y++){int w=1+(b==2&&x>0);U c=get(mask,l-x,s-y,h-b+x+y),len=C[l][x]*C[s][y]*w*c;if(z>=len){z-=len;continue;}assert(c);U j=z/c;z%=c;Q f=j%w?ORIENT:0;j/=w;Q u=dep(comb[x][j/C[s][y]],avail&LOW)|dep(comb[y][j%C[s][y]],avail&~LOW);m[i]=u|f;avail^=u;h-=b-x-y;found=true;break;}assert(found);}assert(z==0);}
 U rank(const Q*m)const{U z=0;Q avail=ALL;int h=Hcap,mask=all;while(mask){int i=first(mask),l=pc(avail&LOW),s=pc(avail&~LOW),b=bs[i],x=pc(m[i]&LOW),y=pc(m[i]&ALL&~LOW),w=1+(b==2&&x>0);Q u=m[i]&ALL;int f=bool(m[i]&ORIENT);mask^=1<<i;assert((u&~avail)==0&&x+y<=b&&b-x-y<=h&&f<w);for(int xx=0;xx<=min(b,l);xx++)for(int yy=max(0,b-xx-h);yy<=min(b-xx,s);yy++){if(xx>x||(xx==x&&yy>=y))continue;z+=C[l][xx]*C[s][yy]*(1+(b==2&&xx>0))*get(mask,l-xx,s-yy,h-b+xx+yy);}z+=(U(subrank[ext(u,avail&LOW)])*C[s][y]*w+U(subrank[ext(u,avail&~LOW)])*w+f)*get(mask,l-x,s-y,h-b+x+y);avail^=u;h-=b-x-y;}assert(z<N);return z;}
};
''' +s[b:]
s=s.replace('ALL=(1u<<L)-1;Hcap=', 'ALL=(1u<<L)-1;LOW=(1u<<L0)-1;Hcap=')
s=s.replace('rr.get(mask,L,Hcap)','rr.get(mask,L0,L-L0,Hcap)')
s=s.replace('n=%d L=%d t=%d full=%llu total=%llu batches=",n,L,t,','n=%d L=%d L0=%d t=%d full=%llu total=%llu batches=",n,L,L0,t,')
a=s.index('  if(b==2){if(H0+2<=G)');b=s.index('  else{I a[Mx]',a)
s=s[:a]+'''  if(b==2){for(int x=0;x<=K;x++)for(int y=x;y<=K;y++){if(x==y&&x<K)continue;int nt=(x==K)+(y==K);if(H0+nt>G)continue;Q u=(x<K?1u<<V[x]:0)|(y<K?1u<<V[y]:0);m[slot]=u;U id=rr.rank(m);ids[x][y]=ids[y][x]=id;val[x][y]=val[y][x]=v[pp][id];if(u&LOW){assert(x<y);m[slot]=u|ORIENT;U jd=rr.rank(m);assert(id!=jd);ids[y][x]=jd;val[y][x]=v[pp][jd];}}out=pairRows(K,V,H0,val,full);}
''' +s[b:]
a=s.index('  if(b==2){const Ranker&r1=');b=s.index('  else for(int x=0;x<=K;x++)',a)
s=s[:a]+'''  if(b==2){const Ranker&r1=*rk[slot][p0+1];for(int x=0;x<=K;x++){if(x==K&&H0==G)continue;m[slot]=x==K?0:1u<<V[x];U id=r1.rank(m);I z=fl(out.one[x],div);assert(out.one[x]!=INF);w[p0+1][id]=z;st.add(z);}for(int x=0;x<=K;x++)for(int y=x;y<=K;y++){if(x==y&&x<K)continue;if(H0+(x==K)+(y==K)>G)continue;assert(out.two[x][y]!=INF&&out.two[y][x]!=INF);U id=ids[x][y],jd=ids[y][x];if(id==jd){I z=fl(min(out.two[x][y],out.two[y][x]),div);v[t][id]=z;st.add(z);}else{I z=fl(out.two[x][y],div),zz=fl(out.two[y][x],div);v[t][id]=z;v[t][jd]=zz;st.add(z);st.add(zz);}}}
''' +s[b:]
s=s.replace('n=atoi(argv[1]);L=atoi(argv[2]);G=n-L;', 'n=atoi(argv[1]);L=atoi(argv[2]);L0=getenv("L0")?atoi(getenv("L0")):0;assert(0<=L0&&L0<=L);G=n-L;')
Path('meter_oriented43.cpp').write_text(s)
